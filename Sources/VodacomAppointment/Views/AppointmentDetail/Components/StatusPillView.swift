import SwiftUI

/// Pill with a coloured dot, e.g. "● Scheduled".
struct StatusPillView: View {
    let status: VisitStatus

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(status.foreground)
                .frame(width: 8, height: 8)
            Text(status.title)
                .font(Theme.Fonts.system(14, .semibold))
        }
        .foregroundColor(status.foreground)
        .padding(.horizontal, 11)
        .padding(.vertical, 6)
        .frame(minHeight: 32)
        .background(status.background)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.pill, style: .continuous))
        .fixedSize()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Status: \(status.title)")
    }
}

struct StatusPillView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 12) {
            ForEach(VisitStatus.allCases) { StatusPillView(status: $0) }
        }
        .padding()
    }
}
