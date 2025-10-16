import Foundation

final class RunLengthModel {
    func prob(history: [SpinEvent], target: Outcome, last3xIndex: Int?) -> Double {
        guard let li = history.lastIndex(where: { $0.outcome == target && $0.is3x }) else { return 0.1 }
        let dist = history.count - li
        let gaps = gapsBetween3x(history: history, target: target)
        let mean = gaps.isEmpty ? 40.0 : Double(gaps.reduce(0,+)) / Double(gaps.count)
        let x = (mean > 0) ? (1.0 - min(1.0, abs((Double(dist) - mean))/max(mean, 1))) : 0.1
        return max(0.05, x)
    }
    private func gapsBetween3x(history: [SpinEvent], target: Outcome) -> [Int] {
        var idxs: [Int] = []
        for (i,e) in history.enumerated() where e.outcome == target && e.is3x { idxs.append(i) }
        guard idxs.count >= 2 else { return [] }
        var out: [Int] = []
        for i in 1..<idxs.count { out.append(idxs[i]-idxs[i-1]) }
        return out
    }
}