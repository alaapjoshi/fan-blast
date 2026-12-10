import Foundation
import SwiftUI

struct FanBlastApp: App {
  var body: some Scene {
    WindowGroup {
      ContentView()
    }
    .windowResizability(.contentSize)
  }
}

let arguments = CommandLine.arguments
if let headlessIndex = arguments.firstIndex(of: "--headless") {
  let seconds = arguments.dropFirst(headlessIndex + 1).first.flatMap { Int($0) } ?? 3
  let load = CPULoad()
  Thread.sleep(forTimeInterval: Double(seconds))
  load.stop()
  exit(0)
}

FanBlastApp.main()
