import Foundation

extension Appointment {
    /// Sample data matching the Figma screen: Tuesday 18 November, 10:00 AM – 12:00 PM.
    static let sample: Appointment = {
        let calendar = Calendar(identifier: .gregorian)
        func date(hour: Int) -> Date {
            calendar.date(from: DateComponents(year: 2025, month: 11, day: 18, hour: hour, minute: 0)) ?? Date()
        }

        return Appointment(
            id: UUID(uuidString: "6F1B7A52-3C0E-4E64-9C1D-0A2D5B8E9A11") ?? UUID(),
            title: "Home broadband installation",
            subtitle: "Assigned service visit",
            visitNumber: 2,
            startDate: date(hour: 10),
            endDate: date(hour: 12),
            customer: Customer(
                name: "Avery Morgan",
                accountType: "Home account",
                phoneNumber: "+27 82 555 0148"
            ),
            address: ServiceAddress(
                street: "24 Rosewood Avenue",
                suburb: "Parkhurst",
                city: "Johannesburg",
                postalCode: "2193"
            ),
            serviceRequest: ServiceRequest(
                number: "SR-2487316",
                serviceType: "New installation",
                localLoopType: "Fibre to the home",
                requiredActions: [
                    "Install fibre ONT and confirm optical signal.",
                    "Connect and test the customer router and Wi-Fi.",
                    "Confirm service is active and explain the setup to the customer."
                ]
            ),
            status: .scheduled
        )
    }()
}
