import Foundation

struct Day06 {
    func run() {
        if let lines = readLines(from: "day06.txt") {
            print(part1(lines))
            print(part2(lines))
        }
    }

    func constructGraph(_ lines: [String]) -> [Int: [Int]] {
        var graph: [Int: [Int]] = [:]

        for line in lines {
            let connections = line.split(separator: "-")
            let node = Int(connections[0]) ?? 0

            let neighbours = connections[1].split(separator: ",")

            for neighbour in neighbours.map({ Int($0) ?? 0 }) {
                if graph[node] != nil {
                    graph[node]?.append(neighbour)
                } else {
                    graph[node] = [neighbour]
                }

                if graph[neighbour] != nil {
                    graph[neighbour]?.append(node)
                } else {
                    graph[neighbour] = [node]
                }
            }
        }

        return graph
    }

    func part1(_ lines: [String]) -> Int {
        let graph = constructGraph(lines)

        var queue = Array(graph.filter( {$0.value.count < 4 && $0.value.count > 0 } ).keys)
        var seen: Set<Int> = Set()
        for node in queue {
            seen.insert(node)
        }

        while queue.count > 1 {
            var nextQueue: [Int] = []
            for node in queue {
                for neighbour in (graph[node] ?? []) {
                    if !(seen.contains(neighbour)) {
                        nextQueue.append(neighbour)
                        seen.insert(neighbour)
                    }
                }
            }
            queue = nextQueue
        }

        return queue[0]
    }

    func part2(_ lines: [String]) -> [(Int, Int)] {
        let graph = constructGraph(lines)

        var queue = [(2026, 0)]
        var seen: Set<Int> = Set([2026])
        var distances = [1: 0, 2: 0, 3: 0]
        let points = [1: (47, 30), 2: (29, 59), 3: (56, 35)]

        while distances.values.contains(0) {
            let (currNode, dist) = queue.removeFirst()

            if distances[currNode] != nil {
                distances[currNode] = dist
            }

            for neighbour in graph[currNode] ?? [] {
                if (!seen.contains(neighbour)) {
                    queue.append((neighbour, dist + 1))
                    seen.insert(neighbour)
                }
            }
        }

        let distFrom = distances[2]!
        let (startingX, startingY) = points[2]!
        var potentials: [(Int, Int)] = []

        for i in -distFrom...distFrom {
            let potentialX = startingX + i
            let potentialY1 = startingY + (distFrom - abs(i))
            let potentialY2 = startingY - (distFrom - abs(i))

            if (abs(potentialX - points[1]!.0) + abs(potentialY1 - points[1]!.1) == distances[1] && abs(potentialX - points[3]!.0) + abs(potentialY1 - points[3]!.1) == distances[3]) {
                potentials.append((potentialX, potentialY1))
            }

            if (abs(potentialX - points[1]!.0) + abs(potentialY2 - points[1]!.1) == distances[1] && abs(potentialX - points[3]!.0) + abs(potentialY2 - points[3]!.1) == distances[3]) {
                potentials.append((potentialX, potentialY2))
            }
        }

        return potentials
    }
}