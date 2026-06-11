import SwiftData
import SwiftUI

@main
struct ThinkTwiceApp: App {
    private let notificationService = NotificationService()

    var body: some Scene {
        WindowGroup {
            HomeView(notificationService: notificationService)
        }
        .modelContainer(for: ReminderItem.self)
    }
}
