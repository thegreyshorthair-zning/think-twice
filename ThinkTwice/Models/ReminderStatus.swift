import Foundation

enum ReminderStatus: String, Codable, CaseIterable {
    case active
    case committed
    case rejected
}
