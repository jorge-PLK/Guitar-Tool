import Foundation
import VideoKit

/// Relevo de fotogramas hacia el receptor de texturas (AppCoreFFI): entrega directa de píxeles, sin cadencia ni cola.
/// `push` llama a `pixelSink` en el hilo que empuja y `stop()` lo corta. El último gana lo resuelve el receptor.
/// Lo usan la cámara en vivo de Grabar (canal `camera`) y la vista previa de Montaje (canal `montage`).
public final class FrameRelay: @unchecked Sendable {
    public let channel: String

    private let pixelSink: @Sendable (FramePixelBuffer, Double) -> Void
    private let lock = NSLock()
    private var stopped = false

    public init(channel: String, pixelSink: @escaping @Sendable (FramePixelBuffer, Double) -> Void) {
        self.channel = channel
        self.pixelSink = pixelSink
    }

    /// Ofrece un fotograma; `false` si el relevo está parado. Llamable desde el callback de captura.
    @discardableResult
    public func push(_ frame: FramePixelBuffer, ptsMs: Double) -> Bool {
        lock.lock(); let off = stopped; lock.unlock()
        if off { return false }
        pixelSink(frame, ptsMs)
        return true
    }

    /// Deja de aceptar fotogramas.
    public func stop() {
        lock.lock(); stopped = true; lock.unlock()
    }
}
