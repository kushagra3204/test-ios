import SwiftUI

enum VisitStatus: String, CaseIterable, Identifiable, Equatable {
    case scheduled
    case onTheWay
    case inProgress
    case completed

    var id: String { rawValue }

    var title: String {
        switch self {
        case .scheduled: return "Scheduled"
        case .onTheWay: return "On the way"
        case .inProgress: return "In progress"
        case .completed: return "Completed"
        }
    }

    var foreground: Color {
        switch self {
        case .scheduled: return Theme.Colors.green
        case .onTheWay: return Theme.Colors.navy
        case .inProgress: return Theme.Colors.amber
        case .completed: return Theme.Colors.muted
        }
    }

    var background: Color {
        switch self {
        case .scheduled: return Theme.Colors.greenBackground
        case .onTheWay: return Theme.Colors.navyBackground
        case .inProgress: return Theme.Colors.amberBackground
        case .completed: return Theme.Colors.subtle
        }
    }
}
