import Foundation
import UserNotifications

final class NotificationService {
    func requestAuthorization() async {
        do {
            _ = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
        } catch {
            assertionFailure("Notification authorization failed: \(error)")
        }
    }

    func scheduleNotification(for item: ReminderItem) {
        let content = UNMutableNotificationContent()
        content.title = item.title.isEmpty ? "Think Twice" : item.title
        content.body = item.note.isEmpty ? "A reminder is ready to review." : item.note
        content.sound = .default

        let trigger: UNNotificationTrigger
        if item.remindAt <= .now {
            trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        } else {
            let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: item.remindAt)
            trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)
        }

        let request = UNNotificationRequest(
            identifier: item.notificationID,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }
}
