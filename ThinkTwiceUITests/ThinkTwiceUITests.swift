import XCTest

final class ThinkTwiceUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testNewReminderScreenLoads() throws {
        let app = XCUIApplication()
        app.launch()

        let newReminderButton = app.buttons["New Reminder"]
        XCTAssertTrue(newReminderButton.waitForExistence(timeout: 3))
        newReminderButton.tap()
        XCTAssertTrue(app.navigationBars["New Reminder"].exists)
    }
}
