import Foundation

final class SequenceModel {
    private var memory: [Outcome] = []

    func reset() { memory.removeAll() }

    func observe3x(event: SpinEvent) {
        memory.append(event.outcome)
        if memory.count > 500 { memory.removeFirst(memory.count - 500) }
    }

    func prob(history: [SpinEvent], target: Outcome) -> Double {
        let look = Array(history.suffix(24))
        let density = look.filter { ($0.outcome == target) || ($0.is2x && $0.outcome == target) }.count
        let teaseMomentum = look.suffix(6).map { $0.outcome == target ? 0 : $0.teasing }.reduce(0,+)
        let base = min(0.6, Double(density)/24.0)
        let mom = min(0.3, Double(teaseMomentum) * 0.03)
        return max(0.05, min(0.95, base + mom))
    }
}