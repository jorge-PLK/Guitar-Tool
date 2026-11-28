import Foundation

/// Trazas del arrastre de la vista previa de Montaje y de la hoja «Encuadre» (diagnóstico del deslizador en Windows).
/// Solo con `TF_TRACE_SCRUB=1`; una línea por evento en stderr, con ms desde el arranque del proceso.
enum ScrubTrace {
    static let enabled = ProcessInfo.processInfo.environment["TF_TRACE_SCRUB"] == "1"

    static var now: Double { ProcessInfo.processInfo.systemUptime }

    static func ms(since start: Double) -> String { String(format: "%.0f", (now - start) * 1000) }

    static func log(_ text: @autoclosure () -> String) {
        guard enabled else { return }
        FileHandle.standardError.write(Data(String(format: "[scrub %.3f] %@\n", now, text()).utf8))
    }
}

/// Ejecuta de una en una las operaciones de un mismo recurso; mientras una corre, las que llegan se funden en la última
/// (las intermedias no se ejecutan: sus llamadores reciben el resultado de la última). Es la regla MO14 («en vivo, una en
/// vuelo, gana la última») aplicada en el núcleo, para que ni el arrastre ni Dart puedan amontonar trabajo.
@MainActor
final class LatestWinsRunner<Value: Sendable> {
    private var running = false
    private var pending: (op: @MainActor () async throws -> Value, waiters: [CheckedContinuation<Value, Error>])?
    /// Operaciones ejecutadas de verdad y pedidas (los tests y las trazas comparan ambas).
    private(set) var executed = 0
    private(set) var requested = 0

    func run(_ op: @escaping @MainActor () async throws -> Value) async throws -> Value {
        requested += 1
        if running {
            return try await withCheckedThrowingContinuation { cont in
                if pending != nil { pending!.op = op; pending!.waiters.append(cont) } else { pending = (op, [cont]) }
            }
        }
        running = true
        let mine: Result<Value, Error>
        executed += 1
        do { mine = .success(try await op()) } catch { mine = .failure(error) }
        drain()
        return try mine.get()
    }

    /// Lanza la operación pendiente (si hay) en una `Task` aparte para no retener al llamador de la anterior.
    private func drain() {
        guard let next = pending else { running = false; return }
        pending = nil
        executed += 1
        Task { @MainActor in
            let result: Result<Value, Error>
            do { result = .success(try await next.op()) } catch { result = .failure(error) }
            for w in next.waiters { w.resume(with: result) }
            drain()
        }
    }
}
