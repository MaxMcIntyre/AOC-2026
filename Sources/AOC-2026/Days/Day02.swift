import Foundation

struct Day02 {
    func run() {
        if let lines = readLines(from: "day02.txt") {
            print(part1(lines))
            print(part2(lines))
        }
    }

    func part1(_ lines: [String]) -> Int {
        let instructions = lines[0]
        let positions: [Character: Int] = [
            "r": 0,
            "o": 1,
            "y": 2,
            "g": 3,
            "b": 4,
            "v": 5
        ]
        var totalDistance = 0
        var currentPosition = 0

        for instruction in instructions {
            let nextPosition = positions[instruction] ?? 0
            if nextPosition == currentPosition {
                totalDistance += 6
            } else {
                totalDistance += modulo((nextPosition - currentPosition), 6)
            }
            currentPosition = nextPosition
        }
        return totalDistance
    }

    func part2(_ lines: [String]) -> Int {
        let positions: [Character] = ["r", "o", "y", "g", "b", "v"]

        let instructions = lines[0]
        var positionFrequencies: [Character: Int] = [:]
        instructions.forEach {positionFrequencies[$0, default: 0] += 1}

        var totalDistance = 0
        var currentPosition = 0

        while positionFrequencies.values.contains(where: { $0 > 0 }) {
            var nextPosition = currentPosition
            for i in 0...6 {
                if (positionFrequencies[positions[modulo(currentPosition - i, 6)]] ?? 0) > 0 {
                    nextPosition = modulo(currentPosition - i, 6)
                    if nextPosition == currentPosition {
                        totalDistance += 6
                    } else {
                        totalDistance += modulo((nextPosition - currentPosition), 6)
                    }
                    currentPosition = nextPosition
                    break
                }
            }

            let frequency = positionFrequencies[positions[currentPosition]] ?? 0
            if frequency > 0 {
                let wraparoundDistance = (frequency - 1) * 6
                totalDistance += wraparoundDistance
                positionFrequencies[positions[currentPosition]] = 0
            }
        }

        return totalDistance
    }
}