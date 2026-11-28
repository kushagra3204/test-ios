import XCTest
@testable import VodacomAppointment

final class AppointmentDetailViewModelTests: XCTestCase {
    private func makeViewModel(
        appointment: Appointment = .sample,
        referenceDate: Date = Appointment.sample.startDate
    ) -> AppointmentDetailViewModel {
        AppointmentDetailViewModel(appointment: appointment, referenceDate: referenceDate)
    }

    func testEyebrowForTodayShowsTodayAndPaddedVisitNumber() {
        XCTAssertEqual(makeViewModel().eyebrow, "TODAY · VISIT 02")
    }

    func testEyebrowForOtherDayShowsDate() {
        let other = Calendar(identifier: .gregorian).date(byAdding: .day, value: -3, to: Appointment.sample.startDate)!
        XCTAssertEqual(makeViewModel(referenceDate: other).eyebrow, "TUE 18 NOV · VISIT 02")
    }

    func testDateHeadingAndTimeRangeMatchDesign() {
        let vm = makeViewModel()
        XCTAssertEqual(vm.dateHeading, "Tuesday, 18 November")
        XCTAssertEqual(vm.timeRange, "10:00 AM – 12:00 PM")
    }

    func testDurationText() {
        XCTAssertEqual(makeViewModel().durationText, "2 hours")
    }

    func testCallURLStripsFormatting() {
        XCTAssertEqual(makeViewModel().callURL?.absoluteString, "tel:+27825550148")
    }

    func testDirectionsURLTargetsAppleMaps() {
        let url = makeViewModel().directionsURL
        XCTAssertEqual(url?.host, "maps.apple.com")
        XCTAssertTrue(url?.absoluteString.contains("daddr=") ?? false)
    }

    func testUpdateStatusChangesAppointmentStatus() {
        let vm = makeViewModel()
        vm.updateStatus(.inProgress)
        XCTAssertEqual(vm.appointment.status, .inProgress)
    }

    func testCustomerInitials() {
        XCTAssertEqual(Appointment.sample.customer.initials, "AM")
    }

    func testAddressLines() {
        XCTAssertEqual(Appointment.sample.address.localityLine, "Parkhurst, Johannesburg, 2193")
    }
}
