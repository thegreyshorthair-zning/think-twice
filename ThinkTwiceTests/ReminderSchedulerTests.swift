import XCTest
@testable import ThinkTwice

final class ReminderSchedulerTests: XCTestCase {
    func testReminderDateAddsSelectedDelay() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let scheduler = ReminderScheduler(calendar: calendar)
        let start = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 5, day: 25, hour: 9)))

        let result = scheduler.reminderDate(from: start, delay: .sevenDays)

        XCTAssertEqual(result, calendar.date(byAdding: .day, value: 7, to: start))
    }

    func testImmediateReminderDateUsesStartDate() throws {
        let scheduler = ReminderScheduler(calendar: Calendar(identifier: .gregorian))
        let start = Date(timeIntervalSince1970: 1_800_000_000)

        let result = scheduler.reminderDate(from: start, delay: .immediate)

        XCTAssertEqual(result, start)
    }

    func testRejectMarksItemRejectedAndReviewed() {
        let scheduler = ReminderScheduler()
        let reviewDate = Date(timeIntervalSince1970: 1_800_000_000)
        let item = ReminderItem(title: "Test", note: "", remindAt: reviewDate)

        scheduler.reject(item, at: reviewDate)

        XCTAssertEqual(item.status, .rejected)
        XCTAssertEqual(item.lastReviewedAt, reviewDate)
    }

    func testCommitMarksItemCommittedAndReviewed() {
        let scheduler = ReminderScheduler()
        let reviewDate = Date(timeIntervalSince1970: 1_800_000_000)
        let item = ReminderItem(title: "Test", note: "", remindAt: reviewDate)

        scheduler.commit(item, at: reviewDate)

        XCTAssertEqual(item.status, .committed)
        XCTAssertEqual(item.lastReviewedAt, reviewDate)
    }

    func testDelayFurtherKeepsItemActiveAndIncrementsCount() {
        let scheduler = ReminderScheduler(calendar: Calendar(identifier: .gregorian))
        let now = Date(timeIntervalSince1970: 1_800_000_000)
        let item = ReminderItem(title: "Test", note: "", remindAt: now)

        scheduler.delay(item, by: .threeDays, from: now)

        XCTAssertEqual(item.status, .active)
        XCTAssertEqual(item.delayCount, 1)
        XCTAssertGreaterThan(item.remindAt, now)
    }
}
