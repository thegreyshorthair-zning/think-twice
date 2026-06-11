import Foundation

enum ReminderDelay: String, CaseIterable, Codable, Identifiable {
    case immediate
    case oneDay
    case threeDays
    case sevenDays
    case thirtyDays

    var id: String { rawValue }

    var days: Int {
        switch self {
        case .immediate: 0
        case .oneDay: 1
        case .threeDays: 3
        case .sevenDays: 7
        case .thirtyDays: 30
        }
    }

    var label: String {
        switch self {
        case .immediate: "Immediately"
        case .oneDay: "1 day"
        case .threeDays: "3 days"
        case .sevenDays: "7 days"
        case .thirtyDays: "30 days"
        }
    }
}
