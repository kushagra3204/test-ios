import SwiftUI

@main
struct VodacomAppointmentApp: App {
    var body: some Scene {
        WindowGroup {
            AppointmentDetailView(
                viewModel: AppointmentDetailViewModel(
                    appointment: .sample,
                    // Sample visit is on 18 Nov 2025; treat that day as "today" so the
                    // eyebrow reads "TODAY · VISIT 02". Remove for real data.
                    referenceDate: Appointment.sample.startDate
                )
            )
            .preferredColorScheme(.light)
        }
    }
}
