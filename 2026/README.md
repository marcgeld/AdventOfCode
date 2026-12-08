# Advent of Code 2026 🎄

A self-contained Swift package targeting macOS 26 or later and requiring Swift 6.4 or later. It has no package dependencies; the 2025 `Shared` target is separate.

## Structure and progress

Each day has `Sources/dayXX/DayXX.swift` and a bundled `Sources/dayXX/input.txt`.
All twelve executables, `day01` through `day12`, are registered in `Package.swift`.

- Day 01: Parts 1 and 2 implemented.
- Day 02: Part 1 implemented; Part 2 is a placeholder.
- Days 03–12: templates with input loading and empty solution stubs.

Unimplemented parts return `0`. Add the day's puzzle input to its `input.txt`, then implement `part1` and `part2` in its Swift file.

## Build and run

From this directory:

```bash
swift build
swift run day01
swift run day02
```

From the repository root:

```bash
swift build --package-path 2026
swift run --package-path 2026 day02
```

## Xcode

Open this directory's `Package.swift` directly in Xcode, choose the desired day's executable scheme and **My Mac**, then press **⌘R**. Show the debug console with **⇧⌘Y** to see output.

See the [repository README](../README.md) for the full layout, requirements, and Xcode troubleshooting.
