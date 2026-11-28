import SwiftUI
import UIKit

struct AppointmentDetailView: View {
    @StateObject private var viewModel: AppointmentDetailViewModel
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL

    init(viewModel: AppointmentDetailViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 0) {
            navigationBar
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    header
                    VStack(spacing: Theme.Spacing.cardGap) {
                        ScheduleCardView(
                            dateHeading: viewModel.dateHeading,
                            timeRange: viewModel.timeRange,
                            duration: viewModel.durationText
                        )
                        CustomerCardView(customer: viewModel.appointment.customer, onCall: call)
                        ServiceAddressCardView(address: viewModel.appointment.address, onDirections: openDirections)
                        VisitDetailsCardView(
                            serviceRequest: viewModel.appointment.serviceRequest,
                            status: viewModel.appointment.status
                        )
                    }
                }
                .padding(.horizontal, Theme.Spacing.screenHorizontal)
                .padding(.top, 20)
                .padding(.bottom, 24)
            }
            PrimaryActionBar(title: "Update visit status") {
                viewModel.isStatusPickerPresented = true
            }
        }
        .background(Theme.Colors.surface.ignoresSafeArea())
        .confirmationDialog(
            "Update visit status",
            isPresented: $viewModel.isStatusPickerPresented,
            titleVisibility: .visible
        ) {
            ForEach(VisitStatus.allCases) { status in
                Button(status.title) { viewModel.updateStatus(status) }
            }
            Button("Cancel", role: .cancel) {}
        }
    }

    // MARK: - Sections

    private var navigationBar: some View {
        VStack(spacing: 0) {
            ZStack {
                Text("Appointment")
                    .font(Theme.Fonts.system(17, .semibold))
                    .foregroundColor(Theme.Colors.ink)
                    .accessibilityAddTraits(.isHeader)

                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Theme.Colors.ink)
                            .frame(width: Theme.Spacing.hitTarget, height: Theme.Spacing.hitTarget)
                    }
                    .accessibilityLabel("Back")

                    Spacer()

                    Menu {
                        Button {
                            UIPasteboard.general.string = viewModel.appointment.serviceRequest.number
                        } label: {
                            Label("Copy service request number", systemImage: "doc.on.doc")
                        }
                        Button(action: openDirections) {
                            Label("Get directions", systemImage: "location")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Theme.Colors.ink)
                            .frame(width: Theme.Spacing.hitTarget, height: Theme.Spacing.hitTarget)
                    }
                    .accessibilityLabel("More appointment options")
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 44)

            Rectangle().fill(Theme.Colors.navBorder).frame(height: 1)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(viewModel.eyebrow)
                .font(Theme.Fonts.system(14, .semibold))
                .tracking(0.2)
                .foregroundColor(Theme.Colors.muted)

            HStack(alignment: .top, spacing: 12) {
                Text(viewModel.appointment.title)
                    .font(Theme.Fonts.system(26, .bold))
                    .tracking(-0.4)
                    .foregroundColor(Theme.Colors.ink)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .accessibilityAddTraits(.isHeader)

                StatusPillView(status: viewModel.appointment.status)
            }
            .padding(.top, 6)

            Text(viewModel.appointment.subtitle)
                .font(Theme.Fonts.system(16))
                .foregroundColor(Theme.Colors.muted)
                .padding(.top, 8)
                .padding(.bottom, 18)
        }
    }

    // MARK: - Actions

    private func call() {
        if let url = viewModel.callURL { openURL(url) }
    }

    private func openDirections() {
        if let url = viewModel.directionsURL { openURL(url) }
    }
}

struct AppointmentDetailView_Previews: PreviewProvider {
    static var previews: some View {
        AppointmentDetailView(viewModel: AppointmentDetailViewModel(appointment: .sample))
    }
}
