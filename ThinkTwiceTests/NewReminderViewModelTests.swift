import XCTest
@testable import ThinkTwice

final class NewReminderViewModelTests: XCTestCase {
    func testMakeReminderTrimsTextAndUsesSelectedDelay() {
        let viewModel = NewReminderViewModel()
        let now = Date(timeIntervalSince1970: 1_800_000_000)

        viewModel.title = "  Buy time  "
        viewModel.note = "  Decide later  "
        viewModel.selectedDelay = .thirtyDays

        let item = viewModel.makeReminder(now: now)

        XCTAssertEqual(item.title, "Buy time")
        XCTAssertEqual(item.note, "Decide later")
        XCTAssertEqual(item.status, .active)
        XCTAssertGreaterThan(item.remindAt, now)
    }
}
