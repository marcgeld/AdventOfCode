import Foundation

@main
struct App {
    static func main() throws {
        let input: String
        let url = Bundle.module.url(forResource: "input", withExtension: "txt")!
        input = try String(contentsOf: url, encoding: .utf8)
        print("Part 1:", try part1(input: input))
        print("Part 2:", try part2(input: input))
    }
}

// MARK: - Helpers

private func productOfThreeIDs(
    counts: [Int: Int],
    sortedBy frequencyOrder: (Int, Int) -> Bool
) -> Int {
    let mostCommon = counts.sorted {
        if $0.value == $1.value { return $0.key < $1.key }
        return frequencyOrder($0.value, $1.value)
    }.prefix(3)

    return mostCommon.reduce(1) { $0 * $1.key }
}

private func countIDs(input: String) throws -> [Int: Int] {
    var counts: [Int: Int] = [:]
    for token in input.split(whereSeparator: \.isWhitespace) {
        guard let id = Int(token) else {
            throw InputError.invalidID(String(token))
        }
        counts[id, default: 0] += 1
    }

    guard counts.count >= 3 else {
        throw InputError.tooFewIDs
    }

    return counts
}

// MARK: - Error
private enum InputError: Error, CustomStringConvertible {
    case invalidID(String)
    case tooFewIDs

    var description: String {
        switch self {
        case .invalidID(let value):
            return "Invalid container ID: \(value)"
        case .tooFewIDs:
            return
                "Add puzzle input to 2026/Sources/day01/input.txt (at least three distinct IDs are required)."
        }
    }
}

// MARK: - Part 1

private func part1(input: String) throws -> Int {
    let counts = try countIDs(input: input)
    return productOfThreeIDs(counts: counts, sortedBy: >)
}

// MARK: - Part 2

private func part2(input: String) throws -> Int {
    let counts = try countIDs(input: input)
    return productOfThreeIDs(counts: counts, sortedBy: <)
}
