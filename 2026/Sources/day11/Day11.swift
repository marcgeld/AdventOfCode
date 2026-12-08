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
    // TODO: Implement Part 1.
    return 0
}

// MARK: - Part 2

private func part2(input: String) throws -> Int {
    // TODO: Implement Part 2.
    return 0
}
