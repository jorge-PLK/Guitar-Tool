import XCTest
@testable import Store

/// `SeparationState.errorCode/errorArgs` (Fase 7f, 5.5a-núcleo-2): aditivos y opcionales en el JSON.
final class SeparationErrorCodeTests: XCTestCase {
    func testOldJSONWithoutCodeStillDecodes() throws {
        let json = #"{"state":"failed","error":"modelo roto"}"#
        let s = try JSONDecoder().decode(SeparationState.self, from: Data(json.utf8))
        XCTAssertEqual(s.error, "modelo roto")
        XCTAssertNil(s.errorCode)
        XCTAssertNil(s.errorArgs)
    }

    func testRoundTripWithCodeAndArgs() throws {
        let s = SeparationState(state: .failed, error: "boom", errorCode: "separation-failed", errorArgs: ["detail": "boom"])
        let back = try JSONDecoder().decode(SeparationState.self, from: JSONEncoder().encode(s))
        XCTAssertEqual(back, s)
    }

    func testNoCodeKeysWhenAbsent() throws {
        let data = try JSONEncoder().encode(SeparationState(state: .done))
        let text = String(decoding: data, as: UTF8.self)
        XCTAssertFalse(text.contains("errorCode"))
        XCTAssertFalse(text.contains("errorArgs"))
    }
}
