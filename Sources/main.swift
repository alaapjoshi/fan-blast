// Fan Blast: pegs every CPU core so the fans spin up. See PLAN.md.
import SwiftUI
import Foundation

let maxSeconds = 60
nonisolated(unsafe) var stopFlag = true
nonisolated(unsafe) var sink = 0.0  // keeps the compiler from deleting the busy loop

/// One busy thread per core until stopFlag is set.
func startLoad() {
    stopFlag = false
    for _ in 0..<ProcessInfo.processInfo.activeProcessorCount {
        Thread.detachNewThread {
            var x = 1.0
            while !stopFlag {
                for _ in 0..<1_000_000 { x = x * 1.0000001 + 0.5 }
                sink = x
            }
        }
    }
}

func thermalName(_ s: ProcessInfo.ThermalState) -> String {
    switch s {
    case .nominal: return "cool"
    case .fair: return "warm"
    case .serious: return "hot"
    case .critical: return "critical"
    @unknown default: return "unknown"
    }
}

final class Blaster: ObservableObject {
    @Published var remaining = 0  // 0 means not running
    @Published var thermal = thermalName(ProcessInfo.processInfo.thermalState)
    private var timer: Timer?

    init() {
        NotificationCenter.default.addObserver(forName: ProcessInfo.thermalStateDidChangeNotification, object: nil, queue: .main) { [weak self] _ in
            let s = ProcessInfo.processInfo.thermalState
            self?.thermal = thermalName(s)
            if s == .serious || s == .critical { self?.stop() }  // safety stop
        }
    }

    func start() {
        startLoad()
        remaining = maxSeconds
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.remaining -= 1
            if self.remaining <= 0 { self.stop() }
        }
    }

    func stop() {
        stopFlag = true
        timer?.invalidate()
        remaining = 0
    }
}

struct ContentView: View {
    @StateObject var blaster = Blaster()

    var body: some View {
        VStack(spacing: 14) {
            Text("Fan Blast").font(.title.bold())
            Button(action: { blaster.remaining > 0 ? blaster.stop() : blaster.start() }) {
                Text(blaster.remaining > 0 ? "Stop (\(blaster.remaining)s)" : "Blast the fans")
                    .font(.title2.bold()).frame(width: 220, height: 56)
            }
            .buttonStyle(.borderedProminent)
            .tint(blaster.remaining > 0 ? .red : .orange)
            Text("Mac is \(blaster.thermal)").foregroundStyle(.secondary)
            Text("Uses every core for \(maxSeconds)s, then stops by itself.\nAlso stops if the Mac gets seriously hot.")
                .font(.caption).foregroundStyle(.secondary).multilineTextAlignment(.center)
        }
        .padding(24).frame(width: 320)
    }
}

struct FanBlastApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }.windowResizability(.contentSize)
    }
}

// `--headless N` runs the load for N seconds and exits (used by `make test`).
if let i = CommandLine.arguments.firstIndex(of: "--headless") {
    let n = i + 1 < CommandLine.arguments.count ? Int(CommandLine.arguments[i + 1]) ?? 3 : 3
    startLoad()
    Thread.sleep(forTimeInterval: Double(n))
    stopFlag = true
    exit(0)
}
FanBlastApp.main()
