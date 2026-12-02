import Foundation

struct Day01 {
    func run() {
        if let lines = readLines(from: "day01.txt") {
            print(part1(lines))
            print(part2(lines))
        }
    }

    func part1(_ lines: [String]) -> Int {
        var frequencies: [Int: Int] = [:]

        lines.forEach {frequencies[Int($0) ?? 0, default:0] += 1}

        let sortedFrequencies = frequencies.sorted(by: { $0.1 < $1.1 } )
        return sortedFrequencies[back: 0].0 * sortedFrequencies[back: 1].0 * sortedFrequencies[back: 2].0
    }

    func part2(_ lines: [String]) -> Int {
        var frequencies: [Int: Int] = [:]

        lines.forEach {frequencies[Int($0) ?? 0, default:0] += 1}
        let sortedFrequencies = frequencies.sorted(by: { $0.1 < $1.1 } )

        return sortedFrequencies[0].0 * sortedFrequencies[1].0 * sortedFrequencies[2].0
    }
}