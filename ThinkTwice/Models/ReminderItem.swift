import Foundation
import SwiftData

@Model
final class ReminderItem {
    var notificationID: String
    var title: String
    var note: String
    var createdAt: Date
    var remindAt: Date
    var statusRawValue: String
    var delayCount: Int
    var lastReviewedAt: Date?

    init(
        notificationID: String = UUID().uuidString,
        title: String,
        note: String,
        createdAt: Date = .now,
        remindAt: Date,
        status: ReminderStatus = .active,
        delayCount: Int = 0,
        lastReviewedAt: Date? = nil
    ) {
        self.notificationID = notificationID
        self.title = title
        self.note = note
        self.createdAt = createdAt
        self.remindAt = remindAt
        self.statusRawValue = status.rawValue
        self.delayCount = delayCount
        self.lastReviewedAt = lastReviewedAt
    }

    var status: ReminderStatus {
        get {
            if statusRawValue == "continued" {
                return .committed
            }
            return ReminderStatus(rawValue: statusRawValue) ?? .active
        }
        set { statusRawValue = newValue.rawValue }
    }

    var isDue: Bool {
        status == .active && remindAt <= .now
    }
}
