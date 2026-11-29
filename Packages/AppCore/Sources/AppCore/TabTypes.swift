import Foundation
import Store
import TabKit

// Tipos JSON de `tab.*` (parte 8.7). Contrato: `Temp/win/step8-contract.md`, «8.7 Tablatura».

extension CoreMessage {
    /// Mensaje de un error de la Tablatura: si el error trae código propio (`CodedFailure`: modelo no disponible, soundfont
    /// ausente…) usa ese código y sus `args`; si no, `fallbackCode` con `args.detail` = el texto del error.
    static func tabError(_ error: Error, fallbackCode: String) -> CoreMessage {
        let text = (error as? LocalizedError)?.errorDescription ?? "\(error)"
        if let c = error as? CodedFailure {
            return CoreMessage(code: c.failureCode, message: text, args: c.failureArgs.mapValues { .string($0) })
        }
        return CoreMessage(code: fallbackCode, message: text, args: ["detail": .string(text)])
    }

    /// Mensaje de la Tablatura con código `tab-…` y texto español de respaldo.
    static func tab(_ code: String, _ message: String, _ args: [String: JSONValue] = [:]) -> CoreMessage {
        CoreMessage(code: code, message: message, args: args)
    }
}

struct TabTuningInfo: Codable, Sendable, Equatable {
    var preset: String
    var name: String
    var strings: [Int]
}

struct TabTrackInfo: Codable, Sendable {
    var id: String
    var name: String
    var kind: String
    var tuning: TabTuningInfo?
    var customTuning: TabTuningInfo?
    var origin: String
    var playerTrack: String?
    /// ready | queued | transcribing | missing | failed
    var transcription: String
    var progress: Double?
    var error: CoreMessage?
    var fingerprint: TrackSourceFingerprint?
    var noteCount: Int
    var muted: Bool
    var solo: Bool
    var dimmed: Bool
    var listening: Bool
    var synth: String?
}

struct TabSelectionInfo: Codable, Sendable {
    var track: String
    var beat: Int
    var tick: Int
    var string: Int?
    /// Resumen por datos (Dart lo compone con `tab_selection*`), sin texto del núcleo.
    var summary: TabSelectionSummary?
    /// Compás de la selección (0-based) y su rango en segundos: lo usa el bucle «Compás N» (Mac `selectedBarRange`).
    var barRange: TabBarRange?
    /// Hay una nota bajo la selección (habilita «Añadir nota»/«–»/«+»/«Borrar» en la barra de edición).
    var hasNote: Bool
}

/// `code`: `drums` (`pieces`), `drumsNoHits`, `note` (`string`, `fret`), `noNote` (`string`). Siempre `bar` y `beat` (1-based).
struct TabSelectionSummary: Codable, Sendable, Equatable {
    var code: String
    var bar: Int
    var beat: Int
    var string: Int?
    var fret: Int?
    /// Códigos de pieza: kick, snare, hiHat, openHiHat, tom, crash.
    var pieces: [String]?
}

/// `code`: `meterBpm` (`bar` = compás «4/4», `bpm`) o `meter` (solo `bar`).
struct TabHeaderSummary: Codable, Sendable, Equatable {
    var code: String
    var bar: String
    var bpm: Int?
}

struct TabBarRange: Codable, Sendable {
    var bar: Int
    var start: Double
    var end: Double
}

struct TabSpanInfo: Codable, Sendable {
    var startTick: Int
    var endTick: Int
}

struct TabState: Codable, Sendable {
    var projectId: String
    var phase: String
    var error: CoreMessage?
    /// Resumen de cabecera por datos (Dart lo compone con `tab_headerSummary`).
    var header: TabHeaderSummary?
    var source: String?
    var tracks: [TabTrackInfo]
    var selectedTrack: String?
    var notices: [CoreMessage]
    var canUndo: Bool
    var canRedo: Bool
    var editMode: Bool
    var graceMode: Bool
    var listenMode: String
    var anySolo: Bool
    var selection: TabSelectionInfo?
    var span: TabSpanInfo?
    var revision: Int
    var flash: CoreMessage?
    /// Solo `tab.edit {op:"key"}`: la tecla se usó (la página hace `preventDefault`).
    var handled: Bool?
}

/// Tabla de tiempos de la rejilla para mapear segundos → compás/fracción igual que `TabScore.position(at:)`.
/// `beats[i]` = inicio del pulso i (orden de rejilla); `beatsPerBar[b]` = pulsos del compás b (los pulsos son
/// uniformes en ticks dentro del compás); `end` = fin de la rejilla (`endTime`).
struct TabTimingInfo: Codable, Sendable, Equatable {
    var beats: [Double]
    var beatsPerBar: [Int]
    var end: Double
}

struct TabScoreResult: Codable, Sendable {
    var json: String
    var trackIndex: Int
    var trackIDs: [String]
    var revision: Int
    /// nil si no hay rejilla.
    var timing: TabTimingInfo?
}

struct TabProgressEvent: Codable, Sendable {
    /// transcribing | done | failed | cancelled
    var state: String
    var track: String
    var fraction: Double
    var error: CoreMessage?
}

struct TabSelectionEvent: Codable, Sendable { var bar: Int; var fraction: Double }
struct TabRangeEvent: Codable, Sendable {
    var startBar: Int
    var startFraction: Double
    var endBar: Int
    var endFraction: Double
}

struct TabQueuedResult: Codable, Sendable { var queued: [String] }
struct TabExportNameResult: Codable, Sendable { var fileName: String }
struct TabExportResult: Codable, Sendable {
    var saved: Bool
    var path: String?
}

struct TabOpenParams: Decodable, Sendable { var projectId: String }
struct TabTrackParams: Decodable, Sendable { var track: String? }
struct TabSourceParams: Decodable, Sendable { var source: String }
struct TabClickParams: Decodable, Sendable {
    var track: Int
    var bar: Int
    var beat: Int
    var shift: Bool?
    var string: Int?
}
struct TabSelectParams: Decodable, Sendable { var track: String; var beat: Int; var tick: Int; var string: Int? }
struct TabSpanParams: Decodable, Sendable {
    var action: String
    /// Solo con `clear`: conserva el ancla del tramo (como Esc / «Sin bucle» de SwiftUI); por defecto la borra.
    var keepAnchor: Bool?
}
struct TabListeningParams: Decodable, Sendable { var track: String?; var on: Bool }
struct TabExportParams: Decodable, Sendable { var data: String; var path: String? }
struct TabEditParams: Decodable, Sendable {
    var op: String
    var value: Int?
    var up: Bool?
    var sign: Int?
    var piece: String?
    var name: String?
    var key: String?
    var shift: Bool?
    var ctrl: Bool?
    var alt: Bool?
    var forward: Bool?
    var track: String?
    var preset: String?
    var on: Bool?
}
