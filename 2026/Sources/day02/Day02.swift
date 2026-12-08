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

// MARK: - Part 1

private func part1(input: String) throws -> Int {
    let colors = Array("roygbv")
    var position = 0
    var distance = 0

    for instruction in input where !instruction.isWhitespace {
        guard let nextPosition = colors.firstIndex(of: instruction) else {
            throw InputError.invalidColor(instruction)
        }

        let step = (nextPosition - position + colors.count) % colors.count
        // The robot must move to the next waypoint, even for the same color.
        distance += step == 0 ? colors.count : step
        position = nextPosition
    }

    return distance
}

private enum InputError: Error, CustomStringConvertible {
    case invalidColor(Character)

    var description: String {
        switch self {
        case .invalidColor(let color):
            return "Invalid waypoint color: \(color)"
        }
    }
}

// MARK: - Part 2

private func part2(input: String) throws -> Int {
    // TODO: Implement Part 2.
    return 0
}
