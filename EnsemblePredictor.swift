import Foundation

enum EnsemblePredictor {
    static func targetOutcome(for mode: EventMode) -> Outcome {
        switch mode {
        case .symbolFocus: return .symbol
        case .raidMadness: return .raid
        case .attackMix:   return .attack
        }
    }
    static func fuse(pR: Double, pM: Double, pT: Double, pF: Double, pS: Double, online: AutoLearning) -> Double {
        let w = online.weights // [w0..w5], w0 = bias
        let z = w[0] + w[1]*pR + w[2]*pM + w[3]*pT + w[4]*pF + w[5]*pS
        let phi = 1.0 / (1.0 + exp(-z))
        return max(0.0, min(1.0, phi))
    }
}