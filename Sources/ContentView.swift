import Foundation
import SwiftUI

struct ContentView: View {
  @StateObject private var blaster = Blaster()

  private var isRunning: Bool {
    blaster.remaining > 0
  }

  private var thermalLabel: String {
    switch blaster.thermalState {
    case .nominal: return "cool"
    case .fair: return "warm"
    case .serious: return "hot"
    case .critical: return "critical"
    @unknown default: return "unknown"
    }
  }

  var body: some View {
    VStack(spacing: Theme.spacing) {
      Text("Fan Blast")
        .font(.title.weight(.semibold))

      Button(action: toggleLoad) {
        Text(isRunning ? "Stop (\(blaster.remaining)s)" : "Blast the fans")
          .font(.headline.monospacedDigit())
          .frame(width: Theme.buttonWidth, height: Theme.buttonHeight)
      }
      .buttonStyle(.borderedProminent)
      .buttonBorderShape(.roundedRectangle(radius: Theme.buttonRadius))
      .tint(Theme.accent)

      Text("Mac is \(thermalLabel)")
        .font(.callout.weight(.medium))

      Text("Uses every core for \(Blaster.duration)s, then stops by itself.\nAlso stops if the Mac gets seriously hot.")
        .font(.caption)
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.center)
    }
    .padding(Theme.padding)
    .frame(width: Theme.windowWidth)
  }

  private func toggleLoad() {
    if isRunning {
      blaster.stop()
    } else {
      blaster.start()
    }
  }
}
