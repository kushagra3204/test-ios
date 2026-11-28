import Foundation

final class AppointmentDetailViewModel: ObservableObject {
    @Published private(set) var appointment: Appointment
    @Published var isStatusPickerPresented = false

    private let referenceDate: Date
    private let calendar: Calendar

    /// - Parameter referenceDate: the date treated as "now" when deciding whether the visit is today.
    init(
        appointment: Appointment,
        referenceDate: Date = Date(),
        calendar: Calendar = Calendar(identifier: .gregorian)
    ) {
        self.appointment = appointment
        self.referenceDate = referenceDate
        self.calendar = calendar
    }

    // MARK: - Header

    /// e.g. "TODAY · VISIT 02"
    var eyebrow: String {
        let day: String
        if calendar.isDate(appointment.startDate, inSameDayAs: referenceDate) {
            day = "TODAY"
        } else {
            day = formatted(appointment.startDate, "EEE d MMM").uppercased()
        }
        return "\(day) · VISIT \(String(format: "%02d", appointment.visitNumber))"
    }

    // MARK: - Schedule

    /// e.g. "Tuesday, 18 November"
    var dateHeading: String {
        formatted(appointment.startDate, "EEEE, d MMMM")
    }

    /// e.g. "10:00 AM – 12:00 PM"
    var timeRange: String {
        "\(formatted(appointment.startDate, "h:mm a")) – \(formatted(appointment.endDate, "h:mm a"))"
    }

    /// e.g. "2 hours", "1 hour", "45 min", "1 hr 30 min"
    var durationText: String {
        let minutes = max(0, Int(appointment.endDate.timeIntervalSince(appointment.startDate) / 60))
        let hours = minutes / 60
        let remainder = minutes % 60
        switch (hours, remainder) {
        case (0, _): return "\(remainder) min"
        case (1, 0): return "1 hour"
        case (_, 0): return "\(hours) hours"
        default: return "\(hours) hr \(remainder) min"
        }
    }

    // MARK: - Actions

    var callURL: URL? {
        let allowed = Set("+0123456789")
        let digits = appointment.customer.phoneNumber.filter { allowed.contains($0) }
        guard !digits.isEmpty else { return nil }
        return URL(string: "tel:\(digits)")
    }

    var directionsURL: URL? {
        var components = URLComponents(string: "https://maps.apple.com/")
        components?.queryItems = [
            URLQueryItem(name: "daddr", value: appointment.address.singleLine),
            URLQueryItem(name: "dirflg", value: "d")
        ]
        return components?.url
    }

    func updateStatus(_ status: VisitStatus) {
        appointment.status = status
    }

    // MARK: - Helpers

    private func formatted(_ date: Date, _ format: String) -> String {
        let formatter = DateFormatter()
        formatter.calendar = calendar
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = format
        return formatter.string(from: date)
    }
}
