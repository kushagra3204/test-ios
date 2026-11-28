import SwiftUI

/// Service address card with a "Directions" outline button.
struct ServiceAddressCardView: View {
    let address: ServiceAddress
    let onDirections: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Service address")
                .font(Theme.Fonts.system(18, .semibold))
                .foregroundColor(Theme.Colors.ink)
                .accessibilityAddTraits(.isHeader)

            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Customer location")
                        .font(Theme.Fonts.system(14, .semibold))
                        .foregroundColor(Theme.Colors.muted)
                    Text("\(address.street)\n\(address.localityLine)")
                        .font(Theme.Fonts.system(16))
                        .foregroundColor(Theme.Colors.ink)
                        .lineSpacing(3)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Button(action: onDirections) {
                    HStack(spacing: 7) {
                        Image(systemName: "location.north")
                            .font(.system(size: 15, weight: .regular))
                            .rotationEffect(.degrees(45))
                        Text("Directions")
                            .font(Theme.Fonts.system(14, .semibold))
                    }
                    .foregroundColor(Theme.Colors.navy)
                    .padding(.horizontal, 12)
                    .frame(minHeight: Theme.Spacing.hitTarget)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: Theme.Radius.button, style: .continuous)
                            .stroke(Theme.Colors.navy, lineWidth: 1)
                    )
                    .fixedSize()
                }
                .accessibilityLabel("Get directions")
            }
        }
        .cardStyle()
    }
}

struct ServiceAddressCardView_Previews: PreviewProvider {
    static var previews: some View {
        ServiceAddressCardView(address: Appointment.sample.address, onDirections: {})
            .padding()
    }
}
