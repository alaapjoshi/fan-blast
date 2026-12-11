# Claims to confirm

| Previous README claim | What the repository supports |
|---|---|
| macOS does not let apps set fan speed directly. | Fan Blast has no fan-control code. Its implementation says nothing about the capabilities of other apps. |
| Loading the CPU makes the fans spin up or reach full effort. | Fan Blast creates CPU load. It does not measure fan speed or verify a fan response on any Mac. |
| The app has a hard time cap and stops whenever the machine is seriously hot. | The window uses a 60-tick timer and observes thermal state changes. It does not check the current thermal state before starting. Headless mode uses the supplied duration and has no thermal observer. |
| Alaap Joshi studies Computer Science and Data Science at Rutgers University–New Brunswick. | The previous README states the affiliation. The project code and license do not verify it. |
