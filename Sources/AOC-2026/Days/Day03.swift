import Foundation

struct Day03 {
    func run() {
        if let lines = readLines(from: "day03.txt") {
            print(part1(lines))
            print(part2(lines))
        }
    }

    func part1(_ grid: [String]) -> Int {
        var noSquares = 0

        for x in 0..<grid.count {
            for y in 0..<grid[x].count {
                if grid[x][y] == "#" {
                    for dx in 1..<grid.count - x {
                        if x+dx < grid.count && y+dx < grid[x].count && grid[x][y+dx] == "#" && grid[x+dx][y] == "#" && grid[x+dx][y+dx] == "#" {
                            noSquares += 1
                        }
                    }
                }
            }
        }

        return noSquares
    }

    func part2(_ grid: [String]) -> Int {
        var noSquares = 0
        
        for x in 0..<grid.count {
            for y in 0..<grid[x].count {
                if grid[x][y] == "#" {
                    for dx in 0..<grid.count - x {
                        for dy in 1..<grid[x].count - y {
                            if x+dx+dy < grid.count && y+dy < grid[x].count && y-dx >= 0 && grid[x+dx][y+dy] == "#" && grid[x+dx+dy][y+dy-dx] == "#" && grid[x+dy][y-dx] == "#" {
                                noSquares += 1
                            }
                        }
                    }
                }
            }
        }

        return noSquares
    }
}