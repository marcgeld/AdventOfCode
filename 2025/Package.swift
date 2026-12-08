// swift-tools-version: 6.2
import PackageDescription

// Extend this range as solutions are added.
let days = (1...12).map { day in
    day < 10 ? "day0\(day)" : "day\(day)"
}

let package = Package(
    name: "AdventOfCode2025",
    platforms: [.macOS(.v26)],
    products: days.map { day in
        .executable(name: day, targets: [day])
    },
    targets: [.target(name: "Shared")]
        + days.map { day in
            .executableTarget(
                name: day,
                dependencies: ["Shared"],
                path: "Sources/\(day)",
                resources: [.copy("input.txt")]
            )
        }
)
