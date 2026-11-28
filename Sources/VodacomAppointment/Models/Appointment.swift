import Foundation

struct Appointment: Identifiable, Equatable {
    let id: UUID
    let title: String
    let subtitle: String
    let visitNumber: Int
    let startDate: Date
    let endDate: Date
    let customer: Customer
    let address: ServiceAddress
    let serviceRequest: ServiceRequest
    var status: VisitStatus
}
