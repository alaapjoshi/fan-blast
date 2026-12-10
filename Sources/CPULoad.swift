import Foundation

final class CPULoad: @unchecked Sendable {
  private let lock = NSLock()
  private var isRunning = true
  // Keep each batch's result observable so the optimizer retains the work.
  private var latestResult = 0.0

  init() {
    for _ in 0..<ProcessInfo.processInfo.activeProcessorCount {
      Thread.detachNewThread { [self] in
        var result = 1.0
        while recordBatch(result) {
          for _ in 0..<1_000_000 {
            result = result * 1.0000001 + 0.5
          }
        }
      }
    }
  }

  func stop() {
    lock.lock()
    isRunning = false
    lock.unlock()
  }

  private func recordBatch(_ result: Double) -> Bool {
    lock.lock()
    defer { lock.unlock() }
    latestResult = result
    return isRunning
  }
}
