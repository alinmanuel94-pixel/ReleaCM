import Foundation

final class AutoLearning {
    // w0..w5 (bias + 5 features)
    private(set) var weights: [Double] = [ -1.2, 1.7, 1.1, 1.4, 0.8, 1.2 ]
    private let lr: Double = 0.02
    private var lastPred: Double = 0.0

    func reset() {
        weights = [ -1.2, 1.7, 1.1, 1.4, 0.8, 1.2 ]
        lastPred = 0
    }
    func observePrediction(_ p: Double) { lastPred = p }

    func observePositive(event: SpinEvent) {
        sgdUpdate(phi: lastPred, label: 1.0, features: [1,1,1,1,1,1])
    }

    private func sgdUpdate(phi: Double, label: Double, features: [Double]) {
        let error = (label - phi)
        var newW: [Double] = []
        for i in 0..<weights.count {
            newW.append(weights[i] + lr * error * features[i])
        }
        weights = newW
    }
}