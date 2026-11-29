import Foundation
import ModelKit
import SourceKit
import Store
import TabKit
import XCTest
@testable import AppCore

/// Mensajes de la Tablatura por código (`CoreMessage {code, message, args}`): un caso por familia.
struct FailingTabTranscriber: TabTranscribing {
    var pitchedError: Error
    var drumsError: Error
    func pitched(url: URL, progress: @escaping @Sendable (Double) -> Void) async throws -> [NoteEvent] { throw pitchedError }
    func drums(url: URL, progress: @escaping @Sendable (Double) -> Void) async throws -> [TranscribedDrumHit] { throw drumsError }
}

struct FailingTabSynth: TabSynthesizing {
    func render(track: TabTrack, in score: TabScore, sampleRate: Double, duration: Double, to url: URL) async throws {
        throw TabFailure(message: "Falta el soundfont de la síntesis (x.sf2).", code: "tab-soundfont-missing", args: ["path": "x.sf2"])
    }
}

@MainActor
final class TabMessageCodeTests: XCTestCase {
    struct Fixture {
        var folder: URL
        var project: Project
        var bridge: Bridge
        var events: StudyTests.Events
    }

    func makeFixture(_ services: TabServices) throws -> Fixture {
        let base = FileManager.default.temporaryDirectory.appendingPathComponent("tabmsg-\(UUID().uuidString)", isDirectory: true)
        let root = base.appendingPathComponent("projects", isDirectory: true)
        let support = base.appendingPathComponent("support", isDirectory: true)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        try FileManager.default.createDirectory(at: support, withIntermediateDirectories: true)
        addTeardownBlock { try? FileManager.default.removeItem(at: base) }

        var p = Project(song: Song(title: "Tema", artist: "Banda", source: "source/original.wav", sourceSHA256: "abc",
                                   sourceFormat: "wav", sourceSampleRate: StudyTests.sampleRate, sourceChannels: 2,
                                   sampleRate: StudyTests.sampleRate, duration: StudyTests.seconds))
        p.separation = SeparationState(state: .done, model: "m", finishedAt: Date(timeIntervalSince1970: 1_700_000_000))
        p.stems = [Stem(kind: .bass, file: "stems/bass.wav"), Stem(kind: .drums, file: "stems/drums.wav")]
        p.tabSource = .automatic
        let folder = root.appendingPathComponent("Banda - Tema", isDirectory: true)
        let layout = ProjectLayout(folder: folder)
        try layout.createSkeleton()
        try StudyTests.writeSine(layout.stemURL(.bass), frequency: 110)
        try StudyTests.writeSine(layout.stemURL(.drums), frequency: 330)
        let src = StudyKitBridge.Source(separationModel: "m", separationFinishedAt: p.separation.finishedAt, sourceSHA256: "abc")
        try StudyKitBridge.saveCache(
            StudyKitBridge.Analysis(beats: [0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0], downbeats: [0.5, 2.5], bpm: 120, beatsPerBar: 4,
                                    chords: [StudyKitBridge.Chord(start: 0, end: 2, index: 0)], key: "C:maj", keyConfidence: 0.4),
            source: src, cache: layout.analysisCache)
        try ProjectFile.save(p, to: folder)

        let events = StudyTests.Events()
        let bridge = try Bridge(options: LaunchOptions(projectsFolder: root, supportDir: support, audio: .simulated), reveal: nil, tab: services)
        bridge.send = { events.add($0) }
        return Fixture(folder: folder, project: p, bridge: bridge, events: events)
    }

    func call(_ f: Fixture, _ method: String, _ params: String = "{}") async -> [String: Any] {
        let out = await f.bridge.router.handle("{\"id\":1,\"method\":\"\(method)\",\"params\":\(params)}")
        return (try? JSONSerialization.jsonObject(with: Data(out.utf8))) as? [String: Any] ?? [:]
    }

    func result(_ f: Fixture, _ method: String, _ params: String = "{}") async throws -> [String: Any] {
        let r = await call(f, method, params)
        return try XCTUnwrap(r["result"] as? [String: Any], "\(method): \(r)")
    }

    func openTab(_ f: Fixture) async throws -> [String: Any] {
        try await result(f, "tab.open", "{\"projectId\":\"\(f.project.id.uuidString)\"}")
    }

    func waitFor(_ timeout: Double = 10, _ cond: () async -> Bool) async -> Bool {
        let end = Date().addingTimeInterval(timeout)
        while Date() < end {
            if await cond() { return true }
            try? await Task.sleep(nanoseconds: 30_000_000)
        }
        return await cond()
    }

    func tracks(_ s: [String: Any]) -> [[String: Any]] { s["tracks"] as? [[String: Any]] ?? [] }
    func track(_ s: [String: Any], _ id: String) -> [String: Any]? { tracks(s).first { $0["id"] as? String == id } }

    // MARK: Transcripción: modelo no disponible, error de pista, progreso con error

    func testTranscriptionFailuresCarryCodes() async throws {
        let failing = FailingTabTranscriber(
            pitchedError: ModelUnavailableError(modelName: "Basic Pitch", reason: .http(404)),
            drumsError: TabFailure(message: "boom"))
        let f = try makeFixture(TabServices(transcriber: failing, synth: FakeTabSynth()))
        _ = try await openTab(f)
        _ = try await result(f, "tab.transcribe")
        let done = await waitFor {
            guard let s = try? await self.result(f, "tab.state") else { return false }
            return self.tracks(s).allSatisfy { $0["transcription"] as? String == "failed" }
        }
        XCTAssertTrue(done)
        let s = try await result(f, "tab.state")

        // Modelo no disponible: código de Estudio y args del modelo.
        let bassErr = try XCTUnwrap(track(s, "bass")?["error"] as? [String: Any])
        XCTAssertEqual(bassErr["code"] as? String, "model-unavailable-http")
        XCTAssertEqual((bassErr["args"] as? [String: Any])?["modelName"] as? String, "Basic Pitch")
        XCTAssertEqual((bassErr["args"] as? [String: Any])?["status"] as? String, "404")
        XCTAssertNotNil(bassErr["message"] as? String)

        // Error de pista genérico (TabFailure): código propio.
        let drumsErr = try XCTUnwrap(track(s, "drums")?["error"] as? [String: Any])
        XCTAssertEqual(drumsErr["code"] as? String, "tab-failed")
        XCTAssertEqual(drumsErr["message"] as? String, "boom")

        // Progreso con error: el mismo CoreMessage.
        let failed = f.events.all("tab.progress").filter { $0.payload["state"] as? String == "failed" }
        let bassEvent = try XCTUnwrap(failed.first { $0.payload["track"] as? String == "bass" })
        XCTAssertEqual((bassEvent.payload["error"] as? [String: Any])?["code"] as? String, "model-unavailable-http")
    }

    // MARK: Síntesis fallida: estado y flash

    func testSynthFailureFlashCarriesCode() async throws {
        let f = try makeFixture(TabServices(transcriber: FakeTabTranscriber(), synth: FailingTabSynth()))
        _ = try await openTab(f)
        _ = try await result(f, "tab.transcribe")
        let ready = await waitFor {
            guard let s = try? await self.result(f, "tab.state") else { return false }
            return self.tracks(s).allSatisfy { $0["transcription"] as? String == "ready" }
        }
        XCTAssertTrue(ready)
        _ = try await result(f, "tab.setAllListening", "{\"on\":true}")
        let flashed = await waitFor {
            guard let s = try? await self.result(f, "tab.state") else { return false }
            return (s["flash"] as? [String: Any])?["code"] as? String == "tab-flash-synth-failed"
        }
        XCTAssertTrue(flashed)
        let s = try await result(f, "tab.state")
        let flash = try XCTUnwrap(s["flash"] as? [String: Any])
        XCTAssertEqual((flash["args"] as? [String: Any])?["reason"] as? String, "tab-soundfont-missing")
        XCTAssertNotNil((flash["args"] as? [String: Any])?["detail"])
    }

    // MARK: Flash de edición

    func testEditFlashCarriesCode() async throws {
        let f = try makeFixture(TabServices(transcriber: FakeTabTranscriber(), synth: FakeTabSynth()))
        _ = try await openTab(f)
        _ = try await result(f, "tab.transcribe")
        let ready = await waitFor {
            guard let s = try? await self.result(f, "tab.state") else { return false }
            return self.tracks(s).allSatisfy { $0["transcription"] as? String == "ready" }
        }
        XCTAssertTrue(ready)
        _ = try await result(f, "tab.selectTrack", "{\"track\":\"bass\"}")
        let s = try await result(f, "tab.edit", "{\"op\":\"ornament\",\"name\":\"grace\"}")
        let flash = try XCTUnwrap(s["flash"] as? [String: Any])
        XCTAssertEqual(flash["code"] as? String, "tab-flash-no-notes")
        XCTAssertEqual(flash["message"] as? String, "No hay ninguna nota seleccionada.")

        let bad = await call(f, "tab.selectTrack", "{\"track\":\"nope\"}")
        let err = try XCTUnwrap(bad["error"] as? [String: Any])
        XCTAssertEqual(err["code"] as? String, "tab-unknown-track")
        XCTAssertEqual((err["args"] as? [String: Any])?["track"] as? String, "nope")
    }

    // MARK: not-open conserva su código genérico

    func testNotOpenKeepsGenericCode() async throws {
        let f = try makeFixture(TabServices(transcriber: FakeTabTranscriber(), synth: FakeTabSynth()))
        let r = await call(f, "tab.state")
        XCTAssertEqual((r["error"] as? [String: Any])?["code"] as? String, "not-open")
    }

    // MARK: Songsterr

    func testSongsterrSearchFailureCarriesCode() {
        let none = SongsterrIssueInfo(SongsterrIssue(SongsterrError.noResults))
        XCTAssertEqual(none.message.code, "songsterr-issue-no-results")
        XCTAssertEqual(none.message.message, "No está en Songsterr.")
        XCTAssertEqual(none.suggestion?.code, "songsterr-suggest-automatic")
        let limited = SongsterrIssueInfo(SongsterrIssue(SongsterrError.httpStatus(429)))
        XCTAssertEqual(limited.message.code, "songsterr-issue-rate-limited")
        let http = SongsterrIssueInfo(SongsterrIssue(SongsterrError.httpStatus(503)))
        XCTAssertEqual(http.message.code, "songsterr-issue-http")
        XCTAssertEqual(http.message.args?["status"], .int(503))
    }

    func testSongsterrLinkLoadFailureCarriesCode() {
        XCTAssertEqual(SongsterrIssueInfo(.invalidLink).message.code, "songsterr-issue-invalid-link")
        let page = SongsterrIssueInfo(SongsterrIssue(HiddenPageError.httpStatus(404)))
        XCTAssertEqual(page.message.code, "songsterr-load-http")
        XCTAssertEqual(SongsterrSheet.message(for: .other("algo raro")).code, "songsterr-issue-other")
        let load = SongsterrSheet.message(for: .other(HiddenPageError.httpStatus(404).errorDescription ?? ""))
        XCTAssertEqual(load.code, "songsterr-load-http")
        XCTAssertEqual(load.args?["status"], .int(404))
        XCTAssertEqual(SongsterrSheet.message(for: SongsterrSheet.issue(for: SongsterrAlignmentError.nothingToAlign)).code,
                       "songsterr-issue-nothing-to-align")
        XCTAssertEqual(SongsterrSheet.message(for: .other(HiddenPageError.unsupported.errorDescription ?? "")).code,
                       "songsterr-load-unsupported")
    }

    func testSongsterrWarningAndWorkingCarryCodes() {
        let w = SongsterrSheet.warning("Compás 3 (0:12): la grabación tiene 1 compás de más.")
        XCTAssertEqual(w.code, "songsterr-warning")
        XCTAssertEqual(w.args?["detail"], .string(w.message))
        XCTAssertEqual(SongsterrSheet.workingMessage("Alineando con el audio…").code, "songsterr-aligning")
        XCTAssertEqual(SongsterrSheet.workingMessage("otra cosa").code, "songsterr-working")
        XCTAssertEqual(SongsterrSheet.percentMessage(0.82).args?["n"], .int(82))
    }
}
