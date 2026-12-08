// swift-tools-version: 6.4
import PackageDescription

// One executable for each puzzle day.
let days = (1...12).map { day in
    day < 10 ? "day0\(day)" : "day\(day)"
}

let package = Package(
    name: "AdventOfCode2026",
    platforms: [.macOS(.v26)],
    products: days.map { day in
        .executable(name: day, targets: [day])
    },
    targets: days.map { day in
        .executableTarget(
            name: day,
            path: "Sources/\(day)",
            resources: [.copy("input.txt")]
        )
    }
)
