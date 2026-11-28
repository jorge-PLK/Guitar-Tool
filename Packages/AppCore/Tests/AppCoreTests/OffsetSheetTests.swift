import AudioKit
import Foundation
import VideoKit
import XCTest
@testable import AppCore

// W2-O: hoja «Ajustar desfase» con el audio en el núcleo (`takeview.openOffset`) y el desfase en vivo en la página
// (la comprobación en JavaScriptCore de take-sync.js se retiró con la UI web de la 7c).

/// Grabar de verdad (audio y cámara simulados): toma nueva → hoja → audio de la toma en el núcleo.
extension RecordTests {
    /// Toma nueva de `seconds` hasta la hoja de desfase; `takeview.openOffset` toma lo que pide Grabar (aún no está en project.json).
    func recordToOffsetSheet(seconds: Double = 1.2) async throws -> (Rig, RecordOffsetInfo) {
        let r = try await makeRig()
        Bridge.wireOffsetSheet(record: r.svc, takeView: r.bridge.takeViewService)
        _ = try await openRecord(r)
        _ = try await snap(r, "record.start")
        await sleep(seconds)
        _ = try await snap(r, "record.stop")
        let s = try await until(r, timeout: 10) { $0.phase == "adjusting" }
        return (r, try XCTUnwrap(s.offset))
    }

    func takeView(_ r: Rig, _ method: String, _ params: String = "{}") async throws -> [String: Any] {
        let o = await call(r.bridge.router, method, params)
        return try XCTUnwrap(o["result"] as? [String: Any], "\(method): \(o)")
    }

    /// Solo suena la toma, a 0 dB, desde 0, sin backing; Grabar queda en pausa; a 1 fotograma del final play vuelve a 0.
    func testOffsetSheetOpensTakeAudioInCore() async throws {
        let (r, o) = try await recordToOffsetSheet()
        let opened = try await takeView(r, "takeview.openOffset")
        XCTAssertEqual(opened["takeId"] as? String, o.takeId)
        XCTAssertEqual(try XCTUnwrap(opened["songStart"] as? Double), o.songStart, accuracy: 1e-9)
        XCTAssertEqual(opened["hasBacking"] as? Bool, false)
        XCTAssertEqual(opened["backingOn"] as? Bool, false)
        XCTAssertEqual(opened["position"] as? Double, 0)
        let duration = try XCTUnwrap(opened["duration"] as? Double)
        XCTAssertEqual(duration, 1.2, accuracy: 0.6)
        let session = try XCTUnwrap(r.bridge.takeViewService.current)
        XCTAssertTrue(session.isOffset)
        XCTAssertEqual(session.base, 0)
        XCTAssertEqual(session.player.tracks.map(\.id), [TakeViewConstants.takeTrackID])
        XCTAssertFalse(try XCTUnwrap(r.svc.controller).player.isPlaying, "Grabar en pausa")
        // Margen de reinicio del Mac (1 fotograma): a 20 ms del final, play vuelve a 0; a 50 ms, sigue desde ahí.
        _ = try await takeView(r, "takeview.seek", "{\"seconds\":\(duration - 0.05)}")
        var played = try await takeView(r, "takeview.play")
        XCTAssertGreaterThan(try XCTUnwrap(played["position"] as? Double), duration - 0.06)
        _ = try await takeView(r, "takeview.pause")
        _ = try await takeView(r, "takeview.seek", "{\"seconds\":\(duration - 0.02)}")
        played = try await takeView(r, "takeview.play")
        XCTAssertLessThan(try XCTUnwrap(played["position"] as? Double), 0.01)
        await r.bridge.closeTakeView()
        _ = try await snap(r, "record.finishOffset", "{\"save\":false}")
        let none = await call(r.bridge.router, "takeview.openOffset")
        XCTAssertEqual((none["error"] as? [String: Any])?["code"] as? String, "no-offset")
        _ = await call(r.router, "record.close")
    }

    /// (c) Cerrar la hoja suelta el reproductor: «Descartar toma» (`record.finishOffset`) lo cierra antes de borrar la carpeta
    /// de la toma (en Windows no se borra un fichero abierto), y `takeview.close` también.
    func testFinishingOffsetSheetReleasesCorePlayer() async throws {
        let (r, o) = try await recordToOffsetSheet()
        _ = try await takeView(r, "takeview.openOffset")
        _ = try await takeView(r, "takeview.play")
        weak var player = r.bridge.takeViewService.current?.player
        weak var audio = r.bridge.takeViewService.current?.audio
        XCTAssertNotNil(player)
        let takeDir = r.layout.takeDirectory(takeId: try XCTUnwrap(UUID(uuidString: o.takeId)))
        XCTAssertTrue(FileManager.default.fileExists(atPath: takeDir.path))
        let s = try await snap(r, "record.finishOffset", "{\"save\":false}")
        XCTAssertEqual(s.phase, "idle")
        XCTAssertNil(r.bridge.takeViewService.current, "el reproductor de la hoja se cierra con la hoja")
        await sleep(0.1)
        XCTAssertNil(audio, "la salida se suelta")
        XCTAssertNil(player, "el reproductor se suelta")
        XCTAssertFalse(FileManager.default.fileExists(atPath: takeDir.path), "toma descartada: carpeta borrada")
        let after = await call(r.bridge.router, "takeview.play")
        XCTAssertEqual((after["error"] as? [String: Any])?["code"] as? String, "not-open")

        // `takeview.close` (la hoja se desmonta) también suelta; el visor normal no lo cierra `record.finishOffset`.
        _ = try await snap(r, "record.start")
        await sleep(1.0)
        _ = try await snap(r, "record.stop")
        _ = try await until(r, timeout: 10) { $0.phase == "adjusting" }
        _ = try await takeView(r, "takeview.openOffset")
        weak var player2 = r.bridge.takeViewService.current?.player
        _ = try await takeView(r, "takeview.close")
        XCTAssertNil(r.bridge.takeViewService.current)
        await sleep(0.1)
        XCTAssertNil(player2)
        _ = try await snap(r, "record.finishOffset", "{\"save\":true,\"makeDefault\":false}")
        _ = await call(r.router, "record.close")
    }

    /// Cambiar el desfase en la hoja no toca el audio del núcleo: ni reinicia ni salta (misma época de reloj, sin seek),
    /// la posición de `takeview.position` sigue avanzando y el reproductor sigue sonando; el desfase solo lo aplica el vídeo.
    func testOffsetChangeDoesNotTouchCoreAudio() async throws {
        let (r, _) = try await recordToOffsetSheet(seconds: 2.0)
        let opened = try await takeView(r, "takeview.openOffset")
        let duration = try XCTUnwrap(opened["duration"] as? Double)
        XCTAssertGreaterThan(duration, 1.0)
        _ = try await takeView(r, "takeview.play")
        let session = try XCTUnwrap(r.bridge.takeViewService.current)
        let epoch = session.epoch
        await sleep(0.2)
        let snap0 = try await takeView(r, "takeview.snapshot")
        var last = try XCTUnwrap(snap0["position"] as? Double)
        for ms in [40.0, -80.0, 15.0] {
            _ = try await snap(r, "record.setOffset", "{\"deltaMs\":\(ms)}")
            await sleep(0.1)
            let snap1 = try await takeView(r, "takeview.snapshot")
            let now = try XCTUnwrap(snap1["position"] as? Double)
            XCTAssertGreaterThanOrEqual(now, last, "la posición no retrocede al cambiar el desfase")
            XCTAssertLessThan(now - last, 0.5, "sin salto de audio")
            last = now
            XCTAssertEqual(session.epoch, epoch, "sin seek ni reinicio del reloj")
            XCTAssertTrue(session.isPlaying)
        }
        await r.bridge.closeTakeView()
        _ = try await snap(r, "record.finishOffset", "{\"save\":false}")
        _ = await call(r.router, "record.close")
    }
}
