import Foundation

final class FrequencyModel {
    func prob(history: [SpinEvent], target: Outcome) -> Double {
        let window = history.suffix(50)
        let c = window.filter{ $0.outcome == target }.count
        return min(0.9, Double(c) / Double(max(1, window.count)))
    }
}