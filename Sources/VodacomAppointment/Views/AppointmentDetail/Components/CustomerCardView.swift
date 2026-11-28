import SwiftUI

/// Customer card: avatar, name, account type, call button and tappable phone number.
struct CustomerCardView: View {
    let customer: Customer
    let onCall: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Customer")
                .font(Theme.Fonts.system(18, .semibold))
                .foregroundColor(Theme.Colors.ink)
                .accessibilityAddTraits(.isHeader)

            HStack(spacing: 12) {
                Text(customer.initials)
                    .font(Theme.Fonts.system(16, .bold))
                    .foregroundColor(Theme.Colors.avatarText)
                    .frame(width: 44, height: 44)
                    .background(Theme.Colors.avatarBackground)
                    .clipShape(Circle())
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 3) {
                    Text(customer.name)
                        .font(Theme.Fonts.system(16, .semibold))
                        .foregroundColor(Theme.Colors.ink)
                    Text(customer.accountType)
                        .font(Theme.Fonts.system(14))
                        .foregroundColor(Theme.Colors.muted)
                }

                Spacer(minLength: 8)

                Button(action: onCall) {
                    Image(systemName: "phone")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(Theme.Colors.navy)
                        .frame(width: 44, height: 44)
                        .background(Color.white)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Theme.Colors.line, lineWidth: 1))
                }
                .accessibilityLabel("Call \(customer.name)")
            }

            Button(action: onCall) {
                Text(customer.phoneNumber)
                    .font(Theme.Fonts.system(15))
                    .foregroundColor(Theme.Colors.navy)
                    .underline()
            }
            .padding(.leading, 56) // 44pt avatar + 12pt gap
            .accessibilityLabel("Phone number \(customer.phoneNumber)")
        }
        .cardStyle()
    }
}

struct CustomerCardView_Previews: PreviewProvider {
    static var previews: some View {
        CustomerCardView(customer: Appointment.sample.customer, onCall: {})
            .padding()
    }
}
