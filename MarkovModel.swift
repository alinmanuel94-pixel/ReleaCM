import Foundation

final class MarkovModel {
    func prob(history: [SpinEvent], target: Outcome) -> Double {
        guard history.count >= 2 else { return 0.1 }
        let last = Array(history.suffix(12))
        var hits = 0, total = 0
        for i in 1..<last.count {
            if last[i-1].outcome == target {
                total += 1
                if last[i].outcome == target { hits += 1 }
            }
        }
        if total == 0 { return 0.2 }
        return min(0.95, max(0.05, Double(hits)/Double(total)))
    }
}