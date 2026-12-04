# Fan Blast

One window, one button: pegs every CPU core so the Mac's fans spin up loud, so you can hear it once.

- Stack: Swift + SwiftUI, one file, built with `swiftc` (same as Clipkeep).
- Safety: runs for 60 s at most, has a Stop button, stops itself if macOS reports a serious or critical thermal state.
- Honest limit: macOS doesn't let apps set fan speed. This only creates heat, so the fans reach whatever speed macOS picks for that load.
- Out of scope: real fan control (needs root + SMC writes or a tool like Macs Fan Control), RPM readout, menu-bar mode.

Milestones: 1) load threads + headless mode + CPU test, 2) window UI, 3) build and open it.
