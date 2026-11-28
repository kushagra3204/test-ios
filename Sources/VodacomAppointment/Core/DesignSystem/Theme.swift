import SwiftUI

/// Design tokens taken from the `:root` CSS variables of the Figma export.
enum Theme {
    enum Colors {
        static let ink = Color(hex: 0x0B0A10)
        static let muted = Color(hex: 0x626267)
        static let red = Color(hex: 0xDE3B3B)
        static let navy = Color(hex: 0x1A467C)
        static let line = Color(hex: 0xE5E5E7)
        static let navBorder = Color(hex: 0xF0F0F1)
        static let surface = Color.white
        static let subtle = Color(hex: 0xF5F5F6)
        static let green = Color(hex: 0x176B45)
        static let greenBackground = Color(hex: 0xE9F5EE)
        static let avatarBackground = Color(hex: 0xF3E7E7)
        static let avatarText = Color(hex: 0x653235)
        static let amber = Color(hex: 0x9A5B00)
        static let amberBackground = Color(hex: 0xFFF3DC)
        static let navyBackground = Color(hex: 0xE8EFF7)
    }

    enum Spacing {
        static let screenHorizontal: CGFloat = 16
        static let cardPadding: CGFloat = 16
        static let cardGap: CGFloat = 14
        static let hitTarget: CGFloat = 44
    }

    enum Radius {
        static let card: CGFloat = 12
        static let iconTile: CGFloat = 12
        static let button: CGFloat = 10
        static let pill: CGFloat = 18
    }

    enum Fonts {
        static func system(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
            .system(size: size, weight: weight)
        }
    }
}
