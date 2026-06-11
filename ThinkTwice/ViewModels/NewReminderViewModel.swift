import Foundation
import Observation

@Observable
final class NewReminderViewModel {
    var title = ""
    var note = ""
    var selectedDelay: ReminderDelay = .oneDay

    private let scheduler: ReminderScheduler

    init(scheduler: ReminderScheduler = ReminderScheduler()) {
        self.scheduler = scheduler
    }

    var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
        !note.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func makeReminder(now: Date = .now) -> ReminderItem {
        ReminderItem(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            note: note.trimmingCharacters(in: .whitespacesAndNewlines),
            createdAt: now,
            remindAt: scheduler.reminderDate(from: now, delay: selectedDelay)
        )
    }

    func reset() {
        title = ""
        note = ""
        selectedDelay = .oneDay
    }
}
