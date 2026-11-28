import SwiftUI

/// Grey card with calendar tile, date, time range and duration.
struct ScheduleCardView: View {
    let dateHeading: String
    let timeRange: String
    let duration: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "calendar")
                .font(.system(size: 21, weight: .regular))
                .foregroundColor(Theme.Colors.red)
                .frame(width: 44, height: 44)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.iconTile, style: .continuous))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 3) {
                Text(dateHeading)
                    .font(Theme.Fonts.system(18, .semibold))
                    .foregroundColor(Theme.Colors.ink)
                Text(timeRange)
                    .font(Theme.Fonts.system(15))
                    .foregroundColor(Theme.Colors.muted)
            }

            Spacer(minLength: 8)

            Text(duration)
                .font(Theme.Fonts.system(14))
                .foregroundColor(Theme.Colors.muted)
                .lineLimit(1)
        }
        .padding(Theme.Spacing.cardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.Colors.subtle)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

struct ScheduleCardView_Previews: PreviewProvider {
    static var previews: some View {
        ScheduleCardView(
            dateHeading: "Tuesday, 18 November",
            timeRange: "10:00 AM – 12:00 PM",
            duration: "2 hours"
        )
        .padding()
    }
}
