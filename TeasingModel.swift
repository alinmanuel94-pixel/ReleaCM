import Foundation

final class TeasingModel {
    func prob(history: [SpinEvent], target: Outcome) -> Double {
        let last = history.suffix(12)
        let tease = last.map{ $0.outcome == target ? 0 : $0.teasing }.reduce(0,+)
        let near2x = last.filter{ $0.outcome == target && $0.is2x }.count
        let score = Double(tease) * 0.06 + Double(near2x) * 0.18
        return max(0.0, min(0.95, score))
    }
}