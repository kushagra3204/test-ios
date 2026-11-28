import Foundation

struct ServiceRequest: Equatable {
    let number: String
    let serviceType: String
    let localLoopType: String
    let requiredActions: [String]
}
