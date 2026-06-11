import Foundation

enum PreviewContent {
    static let dueReminder = ReminderItem(
        title: "Cancel the trial before it renews",
        note: "Check whether the tool is actually useful after a few work sessions.",
        createdAt: .now.addingTimeInterval(-86_400 * 7),
        remindAt: .now.addingTimeInterval(-60)
    )
}
