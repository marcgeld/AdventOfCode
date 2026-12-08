# Advent of Code 🎄

Advent of Code solutions in Swift, organized as a separate, self-contained Swift package for each year. Each day is a standalone executable with its own bundled input.

## Project structure

```text
AdventOfCode/
├── 2025/
│   ├── Package.swift
│   └── Sources/
│       ├── Shared/
│       │   └── Utils.swift
│       └── day01/ … day12/
│           ├── DayXX.swift
│           └── input.txt
└── 2026/
    ├── Package.swift
    ├── README.md
    └── Sources/
        └── day01/ … day12/
            ├── DayXX.swift
            └── input.txt
```

The `Shared` target belongs exclusively to 2025. The 2026 package has no package dependencies, and neither year depends on the other. There is no package manifest at the repository root.

## Requirements

Both packages target macOS 26 or later. The 2025 manifest requires Swift 6.2 or later; the 2026 manifest requires Swift 6.4 or later. Use an Xcode installation or Swift toolchain that supports the year you are building.

## Build and run 🚀

From the repository root, select the year with `--package-path`:

```bash
swift build --package-path 2025
swift build --package-path 2026
swift run --package-path 2025 day01
swift run --package-path 2026 day02
```

Alternatively, run commands from inside a year's directory:

```bash
cd 2026
swift build
swift run day01
```

Executable names are `day01` through `day12` in each package. Use `--package-path` to choose a year; `swift run 2026/day01` is not a package-path command.

## Puzzle input and solutions

Place each day's puzzle input in `<year>/Sources/dayXX/input.txt`. SwiftPM copies it into the target's resource bundle, and the solution reads it with `Bundle.module`.

For 2026, Day 01 has both parts implemented, Day 02 has Part 1 implemented, and Days 03–12 are templates. Unimplemented parts currently return `0`.

To complete a template, add its input and implement `part1` and `part2` in `DayXX.swift`. Days 01–12 are already registered in each manifest. If adding another day, create its source directory and input file, then extend the `days` range in that year's `Package.swift`.

## Xcode

Open `2025/Package.swift` or `2026/Package.swift` directly in Xcode. Work with each year in its own window.

Select the executable scheme for the desired day and choose **My Mac**, then press **⌘R**. Xcode may initially generate a package-named scheme such as **AdventOfCode2026**; this can build the package while Xcode resolves and indexes its targets.

Output appears in the debug console (**⇧⌘Y**). If Xcode still shows errors from the previous folder structure, close the old workspace, reopen the year's manifest, and choose **Product → Clean Build Folder** (**⇧⌘K**) before rebuilding.

## Continuous integration

The **Swift validation** GitHub Actions workflow runs on pushes, pull requests, and manual dispatch. It validates each year's package manifest, runs strict `swift format` lint checks, and builds all executables in debug and release configurations with compiler warnings treated as errors.

CI uses the [`xcode-27` runner](https://github.com/actions/runner-images/blob/main/images/macos/xcode-27-arm64-Readme.md) with Xcode 27.2 selected for Swift 6.4 support. Formatting uses the repository's `.swift-format` configuration: four-space indentation and a 120-column line length. Existing mathematical variable names and `forEach` usage are allowed.

Run the same checks locally from the repository root, replacing `2026` with `2025` to check that package:

```bash
swift package --package-path 2026 dump-package > /dev/null
swift format lint --strict --recursive 2026/Package.swift 2026/Sources
swift build --package-path 2026 --configuration debug -Xswiftc -warnings-as-errors
swift build --package-path 2026 --configuration release -Xswiftc -warnings-as-errors
```

Apply automatic formatting before committing:

```bash
swift format format --in-place --recursive 2025/Package.swift 2025/Sources 2026/Package.swift 2026/Sources
```

There are currently no test targets; these checks validate compilation and code style, not puzzle-answer correctness.
