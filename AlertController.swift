import Foundation

final class AlertController {
    static let shared = AlertController()
    func triggerHighAlert(prob: Double) {
        HapticsManager.shared.vibrateLight()
        NotificationManager.shared.scheduleHigh(prob: Int(prob*100))
    }
    func triggerMasterAlert(prob: Double) {
        HapticsManager.shared.vibrateStrong()
        SoundManager.shared.playMaster()
        NotificationManager.shared.scheduleMaster(prob: Int(prob*100))
    }
}