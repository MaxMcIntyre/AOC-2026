import Foundation

final class Day07 {
    func run() {
        if let lines = readLines(from: "day07.txt") {
            print(part1(lines))
            print(part2(lines))
        }
    }

    func part1(_ lines: [String]) -> (Int, Int) {
        let exactLocation = /([A-Za-z]+) is at (\d+),(\d+)/
        let fromGiven = /([A-Za-z]+) is ([+-]\d+),([+-]\d+) from ([A-Za-z]+)/
        let halfwayBetween = /([A-Za-z]+) is between ([A-Za-z]+) and ([A-Za-z]+)/

        var exacts: [String: (Int, Int)] = [:]
        var offsets: [String: (String, Int, Int)] = [:]
        var halfways: [String: (String, String)] = [:]

        for line in lines {
            if let match = line.firstMatch(of: exactLocation) {
                exacts[String(match.1)] = (Int(match.2) ?? 0, Int(match.3) ?? 0)
            }
            if let match = line.firstMatch(of: fromGiven) {
                offsets[String(match.1)] = (String(match.4), Int(match.2) ?? 0, Int(match.3) ?? 0)
            }
            if let match = line.firstMatch(of: halfwayBetween) {
                halfways[String(match.1)] = (String(match.2), String(match.3))
            }
        }

        func resolveLocation(_ loc: String) -> (Int, Int) {
            if let exact = exacts[loc] {
                return exact
            }

            if let (offsetFrom, x, y) = offsets[loc] {
                let (offsetX, offsetY) = resolveLocation(offsetFrom)
                return (x + offsetX, y + offsetY)
            }

            if let (loc1, loc2) = halfways[loc] {
                let (loc1X, loc1Y) = resolveLocation(loc1)
                let (loc2X, loc2Y) = resolveLocation(loc2)
                return (Int((loc1X + loc2X) / 2), Int((loc1Y + loc2Y) / 2))
            }
            
            return (0, 0)
        }

        return resolveLocation("SHOVEL")
    }

    func part2(_ lines: [String]) -> Int {
        return 0
    }
}