.PHONY: install run test lint

SOURCES := $(wildcard Sources/*.swift)

install:
	swiftc -swift-version 5 -O $(SOURCES) -o FanBlast

run: install
	./FanBlast

# Headless 4 s run; CPU use must be well above one core (ps %cpu is per core, so 800 = 8 cores).
test: install
	@./FanBlast --headless 4 & pid=$$!; sleep 2; cpu=$$(ps -o %cpu= -p $$pid | cut -d. -f1 | tr -d ' '); wait $$pid; echo "cpu=$$cpu%"; test "$$cpu" -gt 300

lint:
	swiftc -swift-version 5 -typecheck $(SOURCES)
