import Foundation
import Store
import XCTest
@testable import AppCore

/// Diagnóstico (no entra en la suite normal): simula el arrastre del deslizador de la vista previa de Montaje y de la hoja
/// «Encuadre» sobre un proyecto REAL (copia clonada) con `MontageServices.production`, en Mac y en Windows. Solo corre con
/// `TF_REAL_SCRUB=<carpeta del proyecto>`. Con `TF_TRACE_SCRUB=1` además saca las trazas del núcleo.
@MainActor
final class MontageScrubBenchTests: XCTestCase {
    final class Emits: @unchecked Sendable {
        private let lock = NSLock()
        private var items: [(at: Double, pts: Double)] = []
        func add(_ pts: Double) { lock.withLock { items.append((ProcessInfo.processInfo.systemUptime, pts)) } }
        var all: [(at: Double, pts: Double)] { lock.withLock { items } }
    }

    func testRealScrub() async throws {
        guard let path = ProcessInfo.processInfo.environment["TF_REAL_SCRUB"], !path.isEmpty,
              FileManager.default.fileExists(atPath: path) else { throw XCTSkip("sin TF_REAL_SCRUB") }
        let folder = URL(fileURLWithPath: path, isDirectory: true)
        let project = try ProjectFile.load(folder: folder)
        let session = StudySession(project: project, folder: folder, store: FileStudyStore(folder: folder))
        let emits = Emits()
        let c = MontageController(session: session, video: nil, store: FileMontageStore(folder: folder), audio: ClockMontageAudio())
        c.onPreviewFrame = { _, pts in emits.add(pts) }
        c.open()
        let end = ProcessInfo.processInfo.systemUptime + 180
        while ProcessInfo.processInfo.systemUptime < end, c.previewPhase != .ready, c.previewPhase != .error {
            try? await Task.sleep(nanoseconds: 50_000_000)
        }
        XCTAssertEqual(c.previewPhase, .ready)
        try await Task.sleep(nanoseconds: 1_000_000_000)

        // 1. Arrastre de la vista previa: 30 seeks a 120 ms, 15 hacia delante y 15 hacia atrás.
        let a = c.span.start, b = c.span.end
        let times: [Double] = (0..<30).map { i in
            let f = i < 15 ? Double(i) / 14 : Double(29 - i) / 14
            return a + (b - a) * f
        }
        for pass in 1...2 {   // la segunda pasada ya con los lectores abiertos
        print("SCRUB pasada \(pass)")
        let renders0 = c.stillRenders, requests0 = c.stillRequests, emits0 = emits.all.count
        var sentAt: [Double] = []
        let t0 = ProcessInfo.processInfo.systemUptime
        for t in times {
            sentAt.append(ProcessInfo.processInfo.systemUptime)
            c.seek(to: t)
            try await Task.sleep(nanoseconds: 120_000_000)
        }
        let lastSent = sentAt.last!
        let drainEnd = ProcessInfo.processInfo.systemUptime + 20
        while ProcessInfo.processInfo.systemUptime < drainEnd, emits.all.count == emits0 || emits.all.last!.at < lastSent {
            try await Task.sleep(nanoseconds: 10_000_000)
        }
        let got = Array(emits.all.dropFirst(emits0))
        let tail = got.last.map { ($0.at - lastSent) * 1000 } ?? -1
        print(String(format: "SCRUB vista previa: %d seeks, %d composiciones pedidas, %d ejecutadas, %d fotogramas emitidos en %.2f s",
                     times.count, c.stillRequests - requests0, c.stillRenders - renders0, got.count, ProcessInfo.processInfo.systemUptime - t0))
        print(String(format: "SCRUB vista previa: tras soltar el último fotograma llegó %.0f ms después del último seek", tail))
        var prev = lastSent
        let gaps = got.map { e -> Double in defer { prev = e.at }; return (e.at - prev) * 1000 }
        print("SCRUB huecos entre emisiones (ms): \(gaps.dropFirst().map { String(format: "%.0f", $0) })")
        }

        // 2. Hoja «Encuadre»: 30 framingFrame con la política una en vuelo (la siguiente al volver la anterior).
        guard let take = c.project.takes.first(where: { $0.videoFile != nil }) else {
            print("SCRUB sin toma con vídeo"); c.close(); return
        }
        var lat: [Double] = []
        for i in 0..<30 {
            let f = i < 15 ? Double(i) / 14 : Double(29 - i) / 14
            let s = ProcessInfo.processInfo.systemUptime
            let r = try await c.framingFrame(takeID: take.id, at: (take.songStart ?? 0) + 0.5 + f * 5)
            lat.append((ProcessInfo.processInfo.systemUptime - s) * 1000)
            XCTAssertGreaterThan(r.width, 0)
        }
        print("SCRUB Encuadre (una en vuelo) latencias ms: \(lat.map { String(format: "%.0f", $0) })")

        // 3. Ráfaga de 10 peticiones simultáneas (varias en vuelo): deben fundirse.
        let tb = ProcessInfo.processInfo.systemUptime
        var tasks: [Task<MontageController.FramingFrame, Error>] = []
        for i in 0..<10 {
            tasks.append(Task { @MainActor in try await c.framingFrame(takeID: take.id, at: (take.songStart ?? 0) + 0.5 + Double(i) * 0.3) })
        }
        var times10: [Double] = []
        for t in tasks { times10.append(try await t.value.time) }
        print(String(format: "SCRUB Encuadre ráfaga de 10: %.0f ms en total, instantes devueltos %@", (ProcessInfo.processInfo.systemUptime - tb) * 1000,
                     times10.map { String(format: "%.2f", $0) }.description))
        c.close()
    }
}
