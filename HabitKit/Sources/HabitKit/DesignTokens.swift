import SwiftUI

/// Central design tokens for HabitKit.
/// Keeping every color, spacing value, and animation curve here means
/// the whole app can be re-themed by editing one file — the same
/// discipline Apple's own HIG encourages (semantic, not literal, values).
public enum HKColor {
    // TODO: wire up HKAccent / HKAccentSoft in an asset catalog later.
    // Using plain colors directly for now avoids requiring Bundle.module,
    // which needs a `resources:` entry in Package.swift to exist.
    public static let accent = Color(red: 0.98, green: 0.35, blue: 0.32) // warm coral
    public static let accentSoft = Color(red: 0.99, green: 0.55, blue: 0.52) // lighter coral
    public static let accentFallback = accent

    public static let background = Color(.systemBackground)
    public static let surface = Color(.secondarySystemBackground)
    public static let textPrimary = Color(.label)
    public static let textSecondary = Color(.secondaryLabel)
    public static let success = Color(red: 0.20, green: 0.78, blue: 0.45)
}

public enum HKSpacing {
    public static let xs: CGFloat = 4
    public static let sm: CGFloat = 8
    public static let md: CGFloat = 16
    public static let lg: CGFloat = 24
    public static let xl: CGFloat = 32
}

public enum HKRadius {
    public static let small: CGFloat = 8
    public static let medium: CGFloat = 14
    public static let large: CGFloat = 20
    public static let pill: CGFloat = 999
}

public enum HKFont {
    public static let title = Font.system(.title2, design: .rounded).weight(.bold)
    public static let headline = Font.system(.headline, design: .rounded)
    public static let body = Font.system(.body, design: .rounded)
    public static let caption = Font.system(.caption, design: .rounded).weight(.medium)
    public static let numeric = Font.system(.title, design: .rounded).weight(.semibold).monospacedDigit()
}

public enum HKMotion {
    /// Snappy, slightly bouncy — used for taps and toggles.
    public static let tap = Animation.spring(response: 0.35, dampingFraction: 0.65)
    /// Smoother, used for larger layout changes (sheet presentation, ring fill).
    public static let flow = Animation.easeInOut(duration: 0.45)
}
