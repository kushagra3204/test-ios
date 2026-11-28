import Foundation

struct Customer: Equatable {
    let name: String
    let accountType: String
    let phoneNumber: String

    /// Up to two initials, e.g. "Avery Morgan" -> "AM".
    var initials: String {
        name.split(separator: " ")
            .prefix(2)
            .compactMap { $0.first }
            .map { String($0).uppercased() }
            .joined()
    }
}
