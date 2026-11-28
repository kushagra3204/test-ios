import SwiftUI

/// Bottom bar with the full-width red "Update visit status" button.
struct PrimaryActionBar: View {
    let title: String
    let action: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Rectangle().fill(Theme.Colors.line).frame(height: 1)
            Button(action: action) {
                HStack(spacing: 9) {
                    Image(systemName: "plus")
                        .font(.system(size: 17, weight: .semibold))
                    Text(title)
                        .font(Theme.Fonts.system(17, .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(Theme.Colors.red)
                .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.button, style: .continuous))
            }
            .padding(.horizontal, Theme.Spacing.screenHorizontal)
            .padding(.top, 12)
            .padding(.bottom, 8)
        }
        .background(Theme.Colors.surface)
    }
}

struct PrimaryActionBar_Previews: PreviewProvider {
    static var previews: some View {
        PrimaryActionBar(title: "Update visit status", action: {})
    }
}
