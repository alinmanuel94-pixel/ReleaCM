import UIKit

final class HapticsManager {
    static let shared = HapticsManager()
    private init() {}

    func vibrateLight() {
        let gen = UIImpactFeedbackGenerator(style: .light)
        gen.prepare(); gen.impactOccurred()
    }
    func vibrateStrong() {
        let gen = UIImpactFeedbackGenerator(style: .heavy)
        gen.prepare(); gen.impactOccurred(intensity: 1.0)
    }
}