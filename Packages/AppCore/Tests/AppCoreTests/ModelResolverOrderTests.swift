import Foundation
import ModelKit
import XCTest
@testable import AppCore

/// Orden de búsqueda de modelos en Windows (5.9): `TF_MODELS_DIR`, luego `<exe>\models\<carpeta>\model.onnx`
/// (solo btc, basic_pitch, lead_rhythm y adtof), luego `ModelStore`. La lógica es portátil; aquí con carpetas temporales.
final class ModelResolverOrderTests: XCTestCase {
    private var tmp: URL!

    override func setUpWithError() throws {
        tmp = FileManager.default.temporaryDirectory.appendingPathComponent("resolver-order-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: tmp, withIntermediateDirectories: true)
    }

    override func tearDownWithError() throws { try? FileManager.default.removeItem(at: tmp) }

    @discardableResult
    private func touch(_ root: String, _ folder: String) throws -> URL {
        let dir = tmp.appendingPathComponent(root, isDirectory: true).appendingPathComponent(folder, isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let url = dir.appendingPathComponent("model.onnx")
        try Data([1]).write(to: url)
        return url
    }

    private func local(_ id: String, env: Bool = false) -> URL? {
        ModelResolver.localModel(id, environment: env ? [ModelResolver.environmentKey: tmp.appendingPathComponent("dev").path] : [:],
                                 executableDirectory: tmp.appendingPathComponent("exe", isDirectory: true), physicalMemory: .max)
    }

    func testBundledFoundNextToExecutable() throws {
        let btc = try touch("exe/models", "btc")
        XCTAssertEqual(local(ModelCatalog.chordsBTC.id)?.path, btc.path)
        for (d, f) in [(ModelCatalog.transcriptionBasicPitch, "basic_pitch"), (ModelCatalog.leadRhythmMelRoformer, "lead_rhythm"),
                       (ModelCatalog.drumsADTOF, "adtof")] {
            XCTAssertNil(local(d.id))
            let url = try touch("exe/models", f)
            XCTAssertEqual(local(d.id)?.path, url.path)
        }
    }

    func testDevelopmentDirectoryWinsOverBundled() throws {
        try touch("exe/models", "btc")
        let dev = try touch("dev", "btc")
        XCTAssertEqual(local(ModelCatalog.chordsBTC.id, env: true)?.path, dev.path)
        // Con la variable puesta pero sin el modelo en ella, cae al empaquetado.
        let bundled = try touch("exe/models", "adtof")
        XCTAssertEqual(local(ModelCatalog.drumsADTOF.id, env: true)?.path, bundled.path)
    }

    func testSeparatorIsFoundNextToExecutableButBeatThisIsNot() throws {
        let bs = try touch("exe/models", "bs_roformer")
        try touch("exe/models", "beat_this")
        XCTAssertEqual(local(ModelCatalog.separatorBSRoformerSW.id)?.path, bs.path)
        XCTAssertNil(local(ModelCatalog.beatsBeatThis.id))
    }

    private final class Counting: ModelDownloading, @unchecked Sendable {
        var calls = 0
        func download(from: URL, to: URL, progress: @escaping @Sendable (Double) -> Void) async throws {
            calls += 1
            throw ModelDownloadError.httpStatus(404)
        }
    }

    private func windowsResolver(_ downloader: Counting) -> ModelResolver {
        let store = ModelStore(root: tmp.appendingPathComponent("store", isDirectory: true), downloader: downloader, format: .onnx)
        var r = ModelResolver(store: store, environment: [:])
        r.windowsLayout = true
        r.executableDirectory = tmp.appendingPathComponent("exe", isDirectory: true)
        return r
    }

    func testSeparatorMissingNeverDownloadsAndSaysWhereToCopy() async throws {
        let dl = Counting()
        do {
            _ = try await windowsResolver(dl).resolve(ModelCatalog.separatorBSRoformerSW.id) { _ in }
            XCTFail("debía fallar")
        } catch let e as ModelUnavailableError {
            let path = tmp.appendingPathComponent("exe/models/bs_roformer/model.onnx").path
            XCTAssertEqual(e.reason, .copyManually(path: path))
            XCTAssertEqual(e.failureCode, "model-missing-local")
            XCTAssertEqual(e.failureArgs, ["modelName": ModelCatalog.separatorBSRoformerSW.displayName, "path": path])
        }
        XCTAssertEqual(dl.calls, 0)
    }

    func testSeparatorNextToExecutableResolvesWithoutDownload() async throws {
        let bs = try touch("exe/models", "bs_roformer")
        let dl = Counting()
        let url = try await windowsResolver(dl).resolve(ModelCatalog.separatorBSRoformerSW.id) { _ in }
        XCTAssertEqual(url.path, bs.path)
        XCTAssertEqual(dl.calls, 0)
    }

    func testBeatThisStillDownloadsOnWindows() async {
        let dl = Counting()
        do {
            _ = try await windowsResolver(dl).resolve(ModelCatalog.beatsBeatThis.id) { _ in }
            XCTFail("debía fallar")
        } catch {
            XCTAssertEqual((error as? ModelUnavailableError)?.reason, .http(404))
        }
        XCTAssertEqual(dl.calls, 1)
    }

    func testNoExecutableDirectoryAndMissingFilesGiveNil() {
        XCTAssertNil(ModelResolver.localModel(ModelCatalog.chordsBTC.id, environment: [:], executableDirectory: nil, physicalMemory: .max))
        XCTAssertNil(local(ModelCatalog.chordsBTC.id))
    }
}
