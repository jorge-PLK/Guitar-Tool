import XCTest
@testable import Store

/// `LibraryFailure` (Fase 7f, 5.5c1): fallos de análisis y guitarras con código opcional. No se persisten, así que no hay
/// proyectos viejos: sin código la interfaz usa el genérico con `args.detail`.
final class LibraryFailureTests: XCTestCase {
    private struct Plain: LocalizedError { var errorDescription: String? { "sin red" } }
    private struct Coded: CodedFailure, LocalizedError {
        var failureCode: String { "guitar-lead-model-unavailable" }
        var failureArgs: [String: String] { ["detail": "x"] }
        var errorDescription: String? { "Modelo de solista no disponible: x" }
    }

    func testUncodedErrorKeepsOnlyMessage() {
        let f = LibraryFailure(Plain())
        XCTAssertEqual(f.message, "sin red")
        XCTAssertNil(f.code)
        XCTAssertTrue(f.args.isEmpty)
    }

    func testCodedErrorCarriesCodeAndArgs() {
        let f = LibraryFailure(Coded())
        XCTAssertEqual(f.code, "guitar-lead-model-unavailable")
        XCTAssertEqual(f.args, ["detail": "x"])
        XCTAssertEqual(f.message, "Modelo de solista no disponible: x")
    }

    func testStringLiteralIsUncodedFailure() {
        let f: LibraryFailure = "sin modelo"
        XCTAssertEqual(f, LibraryFailure(message: "sin modelo"))
    }
}
