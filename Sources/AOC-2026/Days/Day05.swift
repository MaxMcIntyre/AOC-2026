import Foundation
import RegexBuilder

struct Day05 {
    func run() {
        if let lines = readLines(from: "day05.txt") {
            let instructions = lines[0].components(separatedBy: " ")
            print(part1(instructions))
            print(part2(instructions))
        }
    }

    func appendDigit(_ num: Int, toAppend digit: Character) -> Int {
        var numArr = Array(String(num))
        numArr.append(digit)
        return Int(String(numArr)) ?? 0
    }

    func removeLastDigit(_ num: Int) -> Int {
        var numArr = Array(String(num))
        numArr.removeLast()
        return Int(String(numArr)) ?? 0
    }

    func appendToQueue(_ queue: inout [Int], seen: Set<Int>, num: Int) {
        if num < 10000 && !seen.contains(num) {
            queue.append(num)
        }
    }

    func part1(_ instructions: [String]) -> Int {
        var queue = [0]
        var numbersReachable: Set<Int> = Set()

        for _ in 1...3 {
            var nextQueue: [Int] = []
            for num in queue {
                nextQueue.append(Int(String(num, radix: 8)) ?? 0)
                nextQueue.append(Int(String(num).replacingOccurrences(of: "1", with: "9")) ?? 0)
                nextQueue.append(num * 9)
                nextQueue.append(num * 5)
                nextQueue.append(Int(num / 3))
                nextQueue.append(appendDigit(num, toAppend: "6"))
                nextQueue.append(removeLastDigit(num))
                nextQueue.append(appendDigit(num, toAppend: "9"))
                nextQueue.append(Int(String(num).replacingOccurrences(of: "0", with: "2")) ?? 0)
            }

            for num in nextQueue {
                numbersReachable.insert(num)
            }
            queue = nextQueue
        }

        return numbersReachable.reduce(0, +)
    }

    func part2(_ lines: [String]) -> Int {
        var queue = [0]
        var numbersReachable: Set<Int> = Set()

        while queue.count > 0 {
            let num = queue.removeFirst()
            numbersReachable.insert(num)

            appendToQueue(&queue, seen: numbersReachable, num: Int(String(num, radix: 8)) ?? 0)
            appendToQueue(&queue, seen: numbersReachable, num: Int(String(num, radix: 8)) ?? 0)
            appendToQueue(&queue, seen: numbersReachable, num: Int(String(num).replacingOccurrences(of: "1", with: "9")) ?? 0)
            appendToQueue(&queue, seen: numbersReachable, num: num * 9)
            appendToQueue(&queue, seen: numbersReachable, num: num * 5)
            appendToQueue(&queue, seen: numbersReachable, num: Int(num / 3))
            appendToQueue(&queue, seen: numbersReachable, num: appendDigit(num, toAppend: "6"))
            appendToQueue(&queue, seen: numbersReachable, num: removeLastDigit(num))
            appendToQueue(&queue, seen: numbersReachable, num: appendDigit(num, toAppend: "9"))
            appendToQueue(&queue, seen: numbersReachable, num: Int(String(num).replacingOccurrences(of: "0", with: "2")) ?? 0)
        }

        return numbersReachable.reduce(0, +)
    }
}