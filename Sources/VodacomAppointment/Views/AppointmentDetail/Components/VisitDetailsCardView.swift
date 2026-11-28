import SwiftUI

/// "Visit details" card: 2x2 grid, required actions checklist and service request footer.
struct VisitDetailsCardView: View {
    let serviceRequest: ServiceRequest
    let status: VisitStatus

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Visit details")
                .font(Theme.Fonts.system(18, .semibold))
                .foregroundColor(Theme.Colors.ink)
                .padding(.bottom, 12)
                .accessibilityAddTraits(.isHeader)

            Grid(alignment: .topLeading, horizontalSpacing: 12, verticalSpacing: 14) {
                GridRow {
                    detail("Service request", serviceRequest.number)
                    detail("Service type", serviceRequest.serviceType)
                }
                GridRow {
                    detail("Local loop type", serviceRequest.localLoopType)
                    detail("Current status", status.title)
                }
            }

            Rectangle()
                .fill(Theme.Colors.line)
                .frame(height: 1)
                .padding(.vertical, 14)

            Text("Required actions from service request")
                .font(Theme.Fonts.system(14, .semibold))
                .foregroundColor(Theme.Colors.muted)
                .padding(.bottom, 5)

            VStack(alignment: .leading, spacing: 10) {
                ForEach(serviceRequest.requiredActions, id: \.self) { action in
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 19, weight: .regular))
                            .foregroundColor(Theme.Colors.green)
                            .frame(width: 20, height: 20)
                            .padding(.top, 1)
                            .accessibilityHidden(true)
                        Text(action)
                            .font(Theme.Fonts.system(15))
                            .foregroundColor(Theme.Colors.ink)
                            .lineSpacing(3)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }

            VStack(spacing: 0) {
                Rectangle().fill(Theme.Colors.line).frame(height: 1)
                HStack(spacing: 12) {
                    Text("Service request number")
                        .font(Theme.Fonts.system(14))
                        .foregroundColor(Theme.Colors.muted)
                    Spacer(minLength: 8)
                    Text(serviceRequest.number)
                        .font(Theme.Fonts.system(15, .semibold))
                        .foregroundColor(Theme.Colors.ink)
                }
                .padding(.top, 12)
            }
            .padding(.top, 14)
        }
        .cardStyle()
    }

    private func detail(_ label: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(label)
                .font(Theme.Fonts.system(14, .semibold))
                .foregroundColor(Theme.Colors.muted)
            Text(value)
                .font(Theme.Fonts.system(16, .medium))
                .foregroundColor(Theme.Colors.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct VisitDetailsCardView_Previews: PreviewProvider {
    static var previews: some View {
        VisitDetailsCardView(serviceRequest: Appointment.sample.serviceRequest, status: .scheduled)
            .padding()
    }
}
