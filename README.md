# Think Twice

Think Twice is a draft native iOS reminder/note app built with SwiftUI.

## Draft Features

- Create a reminder/note entry from a floating plus button on the main screen.
- Choose a delay with tappable and draggable options: immediately, 1 day, 3 days, 7 days, or 30 days.
- Persist reminders locally with SwiftData.
- Schedule a local notification for the reminder date.
- Review due reminders as swipe cards:
  - swipe left to reject
  - swipe right to commit
  - swipe up to choose a further delay
- Browse committed items in their own tab.

## Stack

- Swift
- SwiftUI
- SwiftData
- UserNotifications
- XCTest and XCUITest

## Run

Open `ThinkTwice.xcodeproj` in Xcode, select the `ThinkTwice` scheme, and run on an iOS 17+ simulator or device.

The command-line build requires a full Xcode developer directory, not only Command Line Tools.
