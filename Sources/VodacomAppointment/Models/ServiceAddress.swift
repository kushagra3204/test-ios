import Foundation

struct ServiceAddress: Equatable {
    let street: String
    let suburb: String
    let city: String
    let postalCode: String

    /// Second display line: "Parkhurst, Johannesburg, 2193".
    var localityLine: String {
        "\(suburb), \(city), \(postalCode)"
    }

    var singleLine: String {
        "\(street), \(localityLine)"
    }
}
