import Foundation

struct Day04 {
    func run() {
        if let lines = readLines(from: "day04.txt") {
            print(part1(lines))
            print(part2(lines))
        }
    }

    func findMinimumInstructions(_ line: String) -> Int {
        let barcode = Array(line)

        for i in 1...barcode.count {
            var groupCanWork = true

            for j in 0..<i {
                let coloursInGroup = Set(barcode.enumerated().filter { modulo($0.offset, i) == j }.map { $0.element })
                if !(coloursInGroup.count == 1 || (coloursInGroup.contains("?") && coloursInGroup.count == 2)) {
                    groupCanWork = false
                    break
                }
            }

            if groupCanWork {
                return i
            }
        }
        
        return barcode.count
    }

    func part1(_ lines: [String]) -> Int {
        var totalInstructions = 0

        for line in lines {
            totalInstructions += findMinimumInstructions(line)
        }

        return totalInstructions
    }

    func part2(_ lines: [String]) -> Int {
        let line = lines.joined()
        return findMinimumInstructions(line)
    }
}