import Foundation
import Combine

final class ReleaCMViewModel: ObservableObject {
    @Published var mode: EventMode = .symbolFocus
    @Published var history: [SpinEvent] = []
    @Published var prediction: Double = 0.0 // 0...1
    @Published var alertThreshold: Double = 0.75

    private var last3xIndex: Int? = nil
    private let ai = AIManager.shared

    func reset() {
        history.removeAll()
        prediction = 0
        last3xIndex = nil
        ai.reset()
    }

    func addMockSpin() {
        let idx = history.count + 1
        let outs: [Outcome] = Outcome.allCases
        let outcome = outs.randomElement() ?? .spin

        let (r1, r2, r3) = Self.mockRows(for: outcome)
        let ev = SpinEvent(index: idx, outcome: outcome, row1: r1, row2: r2, row3: r3)
        history.append(ev)
        if ev.is3x { last3xIndex = ev.index; ai.observe3x(event: ev) }

        prediction = ai.predict(mode: mode, history: history, last3xIndex: last3xIndex)

        if prediction >= alertThreshold {
            AlertController.shared.triggerHighAlert(prob: prediction)
        }
        if prediction >= 0.90 {
            AlertController.shared.triggerMasterAlert(prob: prediction)
        }
    }

    static func mockRows(for outcome: Outcome) -> ([Outcome],[Outcome],[Outcome]) {
        func row(mid: Bool) -> [Outcome] {
            var pool: [Outcome] = Outcome.allCases
            var arr: [Outcome] = []
            for _ in 0..<3 { arr.append(pool.randomElement()!) }
            if mid {
                let k = Int.random(in: 0...3)
                var mids = Array(repeating: outcome, count: k)
                while mids.count < 3 { mids.append(pool.randomElement()!) }
                arr = mids.shuffled()
            }
            return arr
        }
        return (row(mid: false), row(mid: true), row(mid: false))
    }
}