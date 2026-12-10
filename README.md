# Fan Blast

> A one-button macOS app that loads every CPU core so you can hear your Mac's fans spin up, for curious Mac users and anyone testing cooling.

![Swift](https://img.shields.io/badge/Swift-5-F05138?style=flat&logo=swift&logoColor=white) ![SwiftUI](https://img.shields.io/badge/SwiftUI-macOS-0D96F6?style=flat&logo=swift&logoColor=white) ![License](https://img.shields.io/badge/license-MIT-blue?style=flat) ![Platform](https://img.shields.io/badge/platform-macOS-lightgrey?style=flat&logo=apple)

![Project cover](docs/images/cover.png)

## About

macOS does not let apps set fan speed directly, so there is no simple way to hear what the fans sound like at full effort. Fan Blast works around that by creating heat instead: it starts one busy thread per CPU core, and macOS raises the fans to match the load. It is a single Swift file with built-in safety limits: a hard time cap, a Stop button, and an automatic stop based on the system's thermal state.

## Features

- Pegs every CPU core with one click, using one busy-loop thread per active core.
- Stops itself after 60 seconds, with a live countdown on the Stop button.
- Watches macOS thermal state and shows it as cool, warm, hot, or critical.
- Shuts the load off automatically if macOS reports a serious or critical thermal state.
- Runs headless from the command line (`--headless N`) for scripted tests.

## Gallery

<table>
  <tr>
    <td width="50%"><img src="docs/images/gallery-1.png" alt="Flow diagram from the Blast the fans button through Blaster and worker threads to macOS fan response" /><br /><sub>One click starts a busy thread per active core, and macOS adjusts the fan speed.</sub></td>
    <td width="50%"><img src="docs/images/gallery-2.png" alt="Flow diagram showing the Stop button, countdown, and thermal state as triggers for stopping worker threads" /><br /><sub>The Stop button, timer expiry, or a serious or critical thermal state ends the app’s run.</sub></td>
  </tr>
</table>

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend | SwiftUI (single window app) |
| Backend | Swift, Foundation `Thread` and `ProcessInfo` |
| Tools | `swiftc`, GNU Make |

## Getting Started

### Prerequisites

- macOS 13 (Ventura) or later (uses `windowResizability`).
- Xcode Command Line Tools with Swift 5.10 or later (uses `nonisolated(unsafe)`).

### Installation

~~~bash
git clone https://github.com/alaapjoshi/fan-blast.git
cd fan-blast
make install
~~~
This compiles `Sources/main.swift` into a `FanBlast` binary in the repo folder.

### Usage

Open the app window:
~~~bash
make run
~~~
Click **Blast the fans**. The button turns red and counts down from 60 seconds. Click **Stop** to end early. The line below the button shows the current thermal state, for example "Mac is warm".

Run the load without a window for N seconds:
~~~bash
./FanBlast --headless 5
~~~

Run the automated check (4 second headless run, passes if CPU use is above 300%, i.e. more than three cores busy):
~~~bash
make test
~~~
It prints the measured CPU use as `cpu=<N>%`. The number depends on your core count (`ps` reports per core, so 800% means 8 cores).

Typecheck only:
~~~bash
make lint
~~~

## Project Structure

~~~text
fan-blast/
  Sources/main.swift  # the whole app: load threads, thermal watcher, SwiftUI window, headless mode
  Makefile            # install, run, test, lint targets
  PLAN.md             # scope, safety rules, and limits
~~~

## How It Works

`startLoad()` spawns one detached thread per active processor. Each thread runs a tight floating-point loop until a shared stop flag is set; the result is written to a global so the compiler cannot optimize the loop away.

A `Blaster` object owns the run. It starts a one-second timer that counts down from 60 and stops the load at zero. It also subscribes to `ProcessInfo.thermalStateDidChangeNotification`, publishes the current state to the UI, and stops the load if the state becomes serious or critical. The SwiftUI view just toggles start and stop and renders the countdown and thermal label.

~~~mermaid
flowchart LR
    UI[SwiftUI ContentView] -->|start / stop| B[Blaster]
    B -->|startLoad / stopFlag| T[One busy thread per core]
    B -->|60 s countdown| UI
    OS[macOS thermal state notification] -->|serious or critical: stop| B
    B -->|thermal label| UI
~~~

Fan Blast only creates heat. Fan speed is still chosen by macOS for that load.

## Future Improvements

- Show live fan RPM (needs reading SMC sensors).
- Let users pick the run length or the number of cores to load.
- Package it as a signed `.app` bundle for double-click launch.

## Author

**Alaap Joshi** - Computer Science + Data Science, Rutgers University-New Brunswick
[GitHub](https://github.com/alaapjoshi) | [LinkedIn](https://linkedin.com/in/alaapjoshi)

## License

MIT. See [LICENSE](LICENSE).

TODO(Alaap) resolved: The MIT license is present in [LICENSE](LICENSE).
