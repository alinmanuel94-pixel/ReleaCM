import Foundation

final class AIManager {
    static let shared = AIManager()
    private init() {}

    private let runLength = RunLengthModel()
    private let markov = MarkovModel()
    private let teasing = TeasingModel()
    private let freq = FrequencyModel()
    private let seq = SequenceModel()
    private var online = AutoLearning()

    func reset() {
        online.reset()
        seq.reset()
    }

    func observe3x(event: SpinEvent) {
        online.observePositive(event: event)
        seq.observe3x(event: event)
    }

    func predict(mode: EventMode, history: [SpinEvent], last3xIndex: Int?) -> Double {
        guard !history.isEmpty else { return 0 }
        let target = EnsemblePredictor.targetOutcome(for: mode)

        let pR = runLength.prob(history: history, target: target, last3xIndex: last3xIndex)
        let pM = markov.prob(history: history, target: target)
        let pT = teasing.prob(history: history, target: target)
        let pF = freq.prob(history: history, target: target)
        let pS = seq.prob(history: history, target: target)

        let p = EnsemblePredictor.fuse(pR: pR, pM: pM, pT: pT, pF: pF, pS: pS, online: online)
        online.observePrediction(p)
        return p
    }
}