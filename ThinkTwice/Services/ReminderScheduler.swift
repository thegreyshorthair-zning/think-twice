import Foundation

struct ReminderScheduler {
    var calendar: Calendar = .current

    func reminderDate(from startDate: Date, delay: ReminderDelay) -> Date {
        calendar.date(byAdding: .day, value: delay.days, to: startDate) ?? startDate
    }

    func delay(_ item: ReminderItem, by delay: ReminderDelay, from date: Date = .now) {
        item.remindAt = reminderDate(from: date, delay: delay)
        item.delayCount += 1
        item.lastReviewedAt = date
        item.status = .active
    }

    func commit(_ item: ReminderItem, at date: Date = .now) {
        item.status = .committed
        item.lastReviewedAt = date
    }

    func reject(_ item: ReminderItem, at date: Date = .now) {
        item.status = .rejected
        item.lastReviewedAt = date
    }
}
