import Combine
import Foundation

final class Blaster: ObservableObject {
  static let duration = 60

  @Published private(set) var remaining = 0
  @Published private(set) var thermalState = ProcessInfo.processInfo.thermalState

  private var load: CPULoad?
  private var timer: Timer?
  private var thermalObserver: NSObjectProtocol?

  init() {
    thermalObserver = NotificationCenter.default.addObserver(
      forName: ProcessInfo.thermalStateDidChangeNotification,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      self?.updateThermalState()
    }
  }

  deinit {
    if let thermalObserver {
      NotificationCenter.default.removeObserver(thermalObserver)
    }
    timer?.invalidate()
    load?.stop()
  }

  func start() {
    guard load == nil else { return }

    load = CPULoad()
    remaining = Self.duration
    timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
      guard let self else { return }
      self.remaining -= 1
      if self.remaining == 0 {
        self.stop()
      }
    }
  }

  func stop() {
    load?.stop()
    load = nil
    timer?.invalidate()
    timer = nil
    remaining = 0
  }

  private func updateThermalState() {
    thermalState = ProcessInfo.processInfo.thermalState
    if thermalState == .serious || thermalState == .critical {
      stop()
    }
  }
}
