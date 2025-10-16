import UserNotifications

final class NotificationManager {
    static let shared = NotificationManager()
    func request() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert,.sound,.badge]) { _,_ in }
    }
    func scheduleHigh(prob: Int) {
        let c = UNMutableNotificationContent()
        c.title = "HIGH ALERT"
        c.body = "Probabilitate \(prob)% în ≤3 rotiri"
        let t = UNTimeIntervalNotificationTrigger(timeInterval: 0.1, repeats: false)
        let r = UNNotificationRequest(identifier: UUID().uuidString, content: c, trigger: t)
        UNUserNotificationCenter.current().add(r, withCompletionHandler: nil)
    }
    func scheduleMaster(prob: Int) {
        let c = UNMutableNotificationContent()
        c.title = "MASTER ALERT"
        c.body = "Prob \(prob)% — ACUM / ≤3 rotiri"
        let t = UNTimeIntervalNotificationTrigger(timeInterval: 0.1, repeats: false)
        let r = UNNotificationRequest(identifier: UUID().uuidString, content: c, trigger: t)
        UNUserNotificationCenter.current().add(r, withCompletionHandler: nil)
    }
}