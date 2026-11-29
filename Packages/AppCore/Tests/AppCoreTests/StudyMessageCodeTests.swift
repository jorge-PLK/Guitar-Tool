import AudioKit
import ModelKit
import Store
import StemKit
import XCTest
@testable import AppCore

/// Códigos de los fallos de Estudio, separación y guitarras (Fase 7f, 5.5c1).
final class StudyMessageCodeTests: XCTestCase {
    private func failure(_ e: Error) -> CoreMessage { JobEngine.stageFailure("analysis-failed", LibraryFailure(e)) }

    func testModelUnavailableCodes() {
        let http = failure(ModelUnavailableError(modelName: "M", reason: .http(404)))
        XCTAssertEqual(http.code, "model-unavailable-http")
        XCTAssertEqual(http.args, ["modelName": .string("M"), "status": .string("404")])
        XCTAssertEqual(failure(ModelUnavailableError(modelName: "M", reason: .offline)).code, "model-unavailable-offline")
        let other = failure(ModelUnavailableError(modelName: "M", reason: .other("x")))
        XCTAssertEqual(other.code, "model-unavailable")
        XCTAssertEqual(other.args?["detail"], .string("x"))
    }

    func testSeparationCodes() {
        let mem = PortableStemSeparator.translate(.memoryLimitExceeded(peakBytes: 1), limit: 10_000_000_000)
        XCTAssertEqual(failure(mem).code, "separation-memory-limit")
        XCTAssertEqual(failure(mem).args, ["gb": .string("10")])
        let h = failure(PortableStemSeparator.translate(.helperFailed(code: 3, stderrTail: " boom "), limit: 1))
        XCTAssertEqual(h.code, "separation-helper-failed")
        XCTAssertEqual(h.args, ["code": .string("3"), "tail": .string("boom")])
        XCTAssertEqual(failure(PortableStemSeparator.translate(.invalidInput("x"), limit: 1)).code, "separation-invalid-input")
        XCTAssertEqual(failure(SeparationFailure.helperMissing).code, "separation-helper-missing")
        XCTAssertNil(failure(SeparationFailure.helperMissing).args)
        XCTAssertEqual(failure(PortableStudyAnalyzer.MissingSeparation()).code, "separation-not-finished")
    }

    func testGuitarLeadModelCode() {
        let m = failure(PortableGuitarSplitter.LeadModelUnavailable(detail: "d"))
        XCTAssertEqual(m.code, "guitar-lead-model-unavailable")
        XCTAssertEqual(m.args, ["detail": .string("d")])
        XCTAssertNil(failure(PortableGuitarSplitter.LeadModelUnavailable()).args)
    }

    func testUncodedFailureFallsBackToStageCodeWithDetail() {
        let m = JobEngine.stageFailure("guitar-split-failed", LibraryFailure(message: "sin modelo"))
        XCTAssertEqual(m.code, "guitar-split-failed")
        XCTAssertEqual(m.args, ["detail": .string("sin modelo")])
    }

    func testAudioOpenAndPlayErrorsCarryDetailAndCode() {
        let o = AudioErrorText.openError(AudioIOError.alreadyRunning)
        XCTAssertEqual(o.code, "audio-open-failed")
        XCTAssertEqual(o.args?["code"], .string("busy"))
        XCTAssertEqual(AudioErrorText.playError(AudioIOError.alreadyRunning).code, "audio-play-failed")
    }
}

/// `study.play` sin nada que reproducir o con stems ilegibles (usa el rig de `StudyEditsTests`).
extension StudyEditsTests {
    private func playError(_ r: Rig) async -> [String: Any]? {
        _ = try? await open(r)
        return (await call(r, "study.play"))["error"] as? [String: Any]
    }

    func testPlayWithoutStemsFailsWithBackingNoStems() async throws {
        let r = try makeRig()
        let layout = ProjectLayout(folder: r.folder)
        try FileManager.default.removeItem(at: layout.stemURL(.bass))
        try FileManager.default.removeItem(at: layout.stemURL(.drums))
        let e = await playError(r)
        XCTAssertEqual(e?["code"] as? String, "backing-no-stems")
        XCTAssertEqual(e?["message"] as? String, "El tema no tiene stems que reproducir.")
    }

    func testPlayWithUnreadableStemsFailsWithLoadFailedCopyingTheMessage() async throws {
        let r = try makeRig()
        let layout = ProjectLayout(folder: r.folder)
        try Data("no es audio".utf8).write(to: layout.stemURL(.bass))
        try Data("no es audio".utf8).write(to: layout.stemURL(.drums))
        let e = await playError(r)
        XCTAssertEqual(e?["code"] as? String, "load-failed", "\(String(describing: e))")
        let message = try XCTUnwrap(e?["message"] as? String)
        XCTAssertTrue(message.hasPrefix("No se pudieron cargar los stems"), message)
        let detail = (e?["args"] as? [String: Any])?["detail"] as? String
        XCTAssertFalse((detail ?? "").isEmpty)
    }
}
