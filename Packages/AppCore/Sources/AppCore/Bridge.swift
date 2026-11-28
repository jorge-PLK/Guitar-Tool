import Foundation
import SourceKit
import Store

struct AppInfo: Codable, Sendable {
    struct Launch: Codable, Sendable {
        var screen: String?
        var project: String?
        var snapshot: Bool
    }
    var version: String
    var platform: String
    var projectsFolder: String?
    /// Carpeta que propone el primer arranque (la misma que abre `host.pickProjectsFolder`), ruta absoluta por plataforma.
    var proposedProjectsFolder: String?
    var launch: Launch
    /// Lista o álbum importándose (cola en marcha o parada) que sobrevive a una recarga de la página; nil si no hay.
    var playlist: PlaylistSnapshot?
}

/// Puente entre la página (WebView2) y el núcleo Swift: JSON entrante -> `Router` -> `send`.
public final class Bridge: @unchecked Sendable {
    public static let version = "0.1.0"

    public let router = Router()
    private let options: LaunchOptions
    private let projects: ProjectsRoot
    private let lock = NSLock()
    private var _send: @Sendable (String) -> Void = { _ in }
    /// Cola de trabajos y biblioteca viva (8.3a, `JobQueue.swift`).
    let jobs: JobEngine
    /// Instantánea de la lista viva (`PlaylistEngine`), para `app.info`.
    nonisolated(unsafe) var liveList: (@Sendable () async -> PlaylistSnapshot?)?
    /// Backing: tema abierto y reproductor (8.5, `StudyMethods.swift`).
    let studyService: StudyService
    /// Herramientas externas y descargas por enlace (8.3b, `LinkMethods.swift`); nil = las de producción.
    let link: ExternalSources?
    /// Buscador de Spotify (`link.search`); nil = el real (clave en `.env`).
    let spotify: (any SpotifySearching)?
    /// Fotos de artista (`library.artistPhoto`); nil = el servicio real.
    let artistPhotos: (any ArtistPhotoProviding)?
    /// Tablatura (8.7, `TabService.swift`).
    let tabService: TabService
    /// Montaje (W2-M1, `MontageMethods.swift`).
    let montageService: MontageService
    /// Visor de tomas con el audio en el núcleo (W2-V, `TakeViewMethods.swift`).
    let takeViewService: TakeViewService
    /// Conversión HEVC → H.264 de las tomas, bajo demanda (Fase 7c, `VideoConversion.swift`).
    let videoConversion: VideoConversionEngine
    /// Cancelaciones que `shutdownAsync` hace antes de cerrar nada (descargas por enlace, lista); como el
    /// `linkImport?.cancel()` y `playlistImport?.cancel()` de `AppModel.flushForTermination` del Mac.
    private var _shutdownHooks: [@Sendable () async -> Void] = []
    func addShutdownHook(_ hook: @escaping @Sendable () async -> Void) { lock.withLock { _shutdownHooks.append(hook) } }
    var shutdownHooks: [@Sendable () async -> Void] { lock.withLock { _shutdownHooks } }
    private var _host: (any HostServices)?
    /// Grabar (`RecordMethods.swift`); lo usa el cambio de carpeta para saber si hay una toma en curso.
    nonisolated(unsafe) var recordService: RecordService?
    /// Carpeta que propone el primer arranque; los tests la apuntan a un temporal.
    nonisolated(unsafe) public var proposedFolder: URL = Bridge.defaultProposedFolder
    /// Lector del entorno; los tests inyectan uno propio en lugar de tocar el del proceso.
    nonisolated(unsafe) public var environment: @Sendable () -> [String: String] = { ProcessInfo.processInfo.environment }
    /// Variable SOLO PARA PRUEBAS: si trae una ruta, los selectores de carpeta la devuelven sin abrir el diálogo nativo.
    public static let testPickFolderVariable = "TF_TEST_PICK_FOLDER"

    /// Diálogos nativos; los pone el anfitrión (8.3a, `ImportMethods.swift`). Sin él, `host.*` da `unsupported`.
    public var host: (any HostServices)? {
        get { lock.lock(); defer { lock.unlock() }; return _host }
        set { lock.lock(); _host = newValue; lock.unlock() }
    }

    /// La pone el anfitrión; se puede llamar desde cualquier hilo.
    public var send: @Sendable (String) -> Void {
        get { lock.lock(); defer { lock.unlock() }; return _send }
        set { lock.lock(); _send = newValue; lock.unlock() }
    }

    /// Carpeta de proyectos actual.
    public var mediaFolder: URL? { projects.url }

    /// Solo tests: sustituye al explorador.
    private let revealOverride: (@Sendable (URL) throws -> Void)?

    public convenience init(options: LaunchOptions) throws {
        try self.init(options: options, reveal: nil)
    }

    init(options: LaunchOptions, reveal: (@Sendable (URL) throws -> Void)?,
         services: JobServices? = nil, link: ExternalSources? = nil, tab: TabServices? = nil,
         spotify: (any SpotifySearching)? = nil, artistPhotos: (any ArtistPhotoProviding)? = nil,
         videoHooks: VideoConversionEngine.Hooks? = nil) throws {
        self.artistPhotos = artistPhotos
        self.link = link
        self.spotify = spotify
        self.revealOverride = reveal
        self.options = options
        let folder = ProjectsRoot(Bridge.resolveProjectsFolder(options))
        self.projects = folder
        self.jobs = JobEngine.make(options: options, root: folder, services: services)
        // El estudio guarda por la misma `Library` que la cola: un solo escritor de `project.json` (8.3a).
        let queue = self.jobs
        self.studyService = StudyService(options: options, root: folder, storeFactory: { _ in QueueStudyStore(jobs: queue) })
        // 8.5b: análisis y guitarras del tema abierto (`StudyEdits.swift`).
        studyService.attach(jobs: queue)
        let supportDir = options.supportDir
        self.tabService = TabService(studyService: studyService, services: { tab ?? TabServices.production(supportDir: supportDir) },
                                     store: QueueTabStore(jobs: queue))
        self.montageService = MontageService(options: options, root: folder, storeFactory: { _ in QueueMontageStore(jobs: queue) },
                                             reveal: { try (reveal ?? Bridge.revealItem)($0) },
                                             pauseOthers: { [study = self.studyService] in study.current?.controller.stop() })
        self.takeViewService = TakeViewService(options: options, root: folder,
                                               pauseOthers: { [study = self.studyService] in study.current?.controller.stop() })
        self.videoConversion = VideoConversionEngine(jobs: queue, hooks: videoHooks ?? .production(
            sources: link ?? ExternalSources.production(supportDir: options.supportDir, environment: ProcessInfo.processInfo.environment)))
        registerMethods()
    }

    /// `--projects-folder`; si no, la del perfil (`profile.json` dentro de `--support-dir`, o el sitio por defecto).
    static func resolveProjectsFolder(_ o: LaunchOptions) -> URL? {
        if let f = o.projectsFolder { return f }
        let store = o.supportDir.map { ProfileStore(url: $0.appendingPathComponent("profile.json")) } ?? ProfileStore()
        return (try? store.load())?.projectsFolder
    }

    /// Mensaje JSON de la página. No bloquea: el trabajo va en una Task y la respuesta sale por `send`.
    public func receive(_ json: String) {
        Task { [router] in
            let response = await router.handle(json)
            self.send(response)
        }
    }

    /// Envía un evento a la página.
    public func emit<T: Encodable>(_ event: String, _ payload: T) {
        if let m = Router.eventMessage(event, payload) { send(m) }
    }

    private func registerMethods() {
        let info = AppInfo(
            version: Bridge.version, platform: Bridge.platform,
            projectsFolder: nil,
            launch: .init(screen: options.screen, project: options.project, snapshot: options.snapshot != nil))
        router.register("app.info") { [weak self] (_: Empty) -> AppInfo in
            var i = info
            i.projectsFolder = self?.projects.url?.path
            i.proposedProjectsFolder = self?.proposedFolder.path
            if let live = self?.liveList { i.playlist = await live() }
            return i
        }

        let root = projects
        let jobs = self.jobs
        router.register("library.list") { (_: Empty) -> LibraryListResult in
            jobs.overlay(try Bridge.service(root).list())
        }
        registerImportMethods(root: projects, options: options)
        registerLinkMethods(root: projects, options: options)
        registerArtistPhotoMethods(options: options)   // B4, `ArtistPhotoMethods.swift`
        registerSettingsMethods(root: projects, options: options)
        studyService.setSink { [weak self] in self?.send($0) }
        studyService.register(on: router)
        registerAudioMethods(options: options)   // W2-C, `AudioMethods.swift`
        registerRecordMethods(options: options)   // W2-R1, `RecordMethods.swift`
        tabService.hostProvider = { [weak self] in self?.host }
        tabService.setSink { [weak self] in self?.send($0) }
        tabService.register(on: router)
        registerMontageMethods()   // W2-M1, `MontageMethods.swift`
        registerTakeViewMethods()   // W2-V, `TakeViewMethods.swift`
        registerVideoConversion()   // Fase 7c, HEVC → H.264 (`VideoConversion.swift`), tras `record.*`
        let opener = revealOverride
        router.register("library.reveal") { (p: ProjectIDParams) -> RevealResult in
            guard let id = UUID(uuidString: p.id) else {
                throw RPCError(code: "bad-params", message: "«id» no es un UUID.")
            }
            let folder = try Bridge.service(root).folder(id: id)
            guard FileManager.default.fileExists(atPath: folder.path) else {
                throw RPCError(code: "project-folder-missing", message: "La carpeta del tema no existe.",
                               args: ["path": .string(folder.path)])
            }
            try (opener ?? Bridge.openFolder)(folder)
            return RevealResult(revealed: true)
        }
        router.register("library.project") { (p: ProjectIDParams) -> ProjectDetailResult in
            guard let id = UUID(uuidString: p.id) else {
                throw RPCError(code: "bad-params", message: "«id» no es un UUID.")
            }
            return try Bridge.service(root).detail(id: id)
        }
        router.register("library.takeBacking") { (p: TakeBackingParams) -> TakeBackingResult in
            guard let id = UUID(uuidString: p.id), let takeId = UUID(uuidString: p.takeId) else {
                throw RPCError(code: "bad-params", message: "«id» y «takeId» deben ser UUID.")
            }
            return try Bridge.service(root).takeBacking(id: id, takeId: takeId)
        }
    }

    /// Abre la carpeta en el explorador del sistema. Sustituible en tests.
    static func openFolder(_ url: URL) throws {
        let p = Process()
        #if os(Windows)
        p.executableURL = URL(fileURLWithPath: "C:\\Windows\\explorer.exe")
        #else
        p.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        #endif
        p.arguments = [url.path]
        do { try p.run() } catch {
            throw RPCError(code: "library-reveal-failed", message: "No se pudo abrir la carpeta: \(error)",
                           args: ["detail": .string("\(error)")])
        }
    }

    /// Muestra un fichero SELECCIONADO en el gestor de archivos (`montage.reveal`): macOS `open -R`, Windows `explorer /select,`.
    /// Una carpeta (o una ruta que ya no existe) se abre con `openFolder`. Sustituible en tests.
    static func revealItem(_ url: URL) throws {
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDir), !isDir.boolValue else {
            return try openFolder(url)
        }
        let p = Process()
        #if os(Windows)
        p.executableURL = URL(fileURLWithPath: "C:\\Windows\\explorer.exe")
        p.arguments = ["/select,\(url.path.replacingOccurrences(of: "/", with: "\\"))"]
        #else
        p.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        p.arguments = ["-R", url.path]
        #endif
        do { try p.run() } catch {
            throw RPCError(code: "reveal-file-failed", message: "No se pudo mostrar el fichero: \(error)",
                           args: ["detail": .string("\(error)")])
        }
    }

    static func service(_ root: ProjectsRoot) throws -> LibraryService { try service(root.url) }

    static func service(_ root: URL?) throws -> LibraryService {
        guard let root else {
            throw RPCError(code: "no-projects-folder", message: "No hay carpeta de proyectos configurada.")
        }
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: root.path, isDirectory: &isDir), isDir.boolValue else {
            throw RPCError(code: "no-projects-folder", message: "La carpeta de proyectos no existe: \(root.path)",
                          args: ["path": .string(root.path)])
        }
        return LibraryService(root: root)
    }

    static var platform: String {
        #if os(Windows)
        "windows"
        #else
        "macos"
        #endif
    }
}
