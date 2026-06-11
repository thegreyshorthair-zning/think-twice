import Foundation
import Observation

@Observable
final class SwipeReviewViewModel {
    private let scheduler: ReminderScheduler

    init(scheduler: ReminderScheduler = ReminderScheduler()) {
        self.scheduler = scheduler
    }

    func reject(_ item: ReminderItem) {
        scheduler.reject(item)
    }

    func commit(_ item: ReminderItem) {
        scheduler.commit(item)
    }

    func delayFurther(_ item: ReminderItem, delay: ReminderDelay) {
        scheduler.delay(item, by: delay)
    }
}
