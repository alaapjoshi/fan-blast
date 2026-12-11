<p align="center"><img src="docs/images/banner.png" alt="Fan Blast, a macOS CPU load utility"></p>

Fan Blast is a one-button macOS app for curious Mac owners who want to hear their fans spin up under CPU load.

![Swift](https://img.shields.io/badge/Swift-5-F05138?style=flat&logo=swift&logoColor=white) ![SwiftUI](https://img.shields.io/badge/SwiftUI-macOS-0D96F6?style=flat&logo=swift&logoColor=white) ![License](https://img.shields.io/badge/license-MIT-blue?style=flat) ![Platform](https://img.shields.io/badge/platform-macOS-lightgrey?style=flat&logo=apple)

## Highlights

- **One worker thread per active CPU core** starts when you click **Blast the fans**.
- **60-second countdown** in the window, with a **Stop** button and automatic stop when macOS reports a change to serious or critical thermal state.
- **97 lines of Swift** cover the interface, CPU workers, thermal monitor, and headless mode.
- **Over 300% CPU** is the smoke test’s pass threshold. The test samples CPU usage during a four-second headless run.

## Gallery

<table>
  <tr>
    <td width="50%"><img src="docs/images/gallery-1.png" alt="Flow diagram from the Blast the fans button through Blaster and worker threads to macOS fan response"><br><sub>How a click starts the CPU load.</sub></td>
    <td width="50%"><img src="docs/images/gallery-2.png" alt="Flow diagram showing the Stop button, countdown, and thermal state as triggers for stopping worker threads"><br><sub>How a windowed run ends.</sub></td>
  </tr>
</table>

## How it works

Each worker runs a floating-point loop until it sees the shared stop flag. In the window, `Blaster` runs the countdown and updates the thermal label from macOS notifications.

## Run it

Requires macOS 13 or later and Xcode Command Line Tools with Swift 5.10 or later.

```bash
git clone https://github.com/alaapjoshi/fan-blast.git
cd fan-blast
make install
make run
```

Click **Blast the fans** to start or **Stop** to end the run early.

```bash
./FanBlast --headless 5  # Run for five seconds without a window
make test               # Build and run the CPU smoke test
make lint               # Type-check the source
```

## Stack

Swift and SwiftUI for the window, Foundation’s `Thread` and `ProcessInfo` for CPU load and thermal state, and `swiftc` and GNU Make for builds.

## Notes

- macOS controls fan speed. Fan response depends on the machine and its thermal conditions.
- Headless mode runs for the requested duration and skips the window’s countdown and thermal stop.
- The smoke test uses a single `ps` sample. Passing depends on the machine’s available CPU capacity.
- The build produces a local executable. Project scope and planned work are in [PLAN.md](PLAN.md).

## Author and license

Alaap Joshi · [GitHub](https://github.com/alaapjoshi) · [LinkedIn](https://linkedin.com/in/alaapjoshi)

[MIT License](LICENSE)
