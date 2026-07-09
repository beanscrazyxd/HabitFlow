import SwiftUI

/// A pill-shaped primary button with a press-scale micro-interaction.
/// Demonstrates: custom ButtonStyle, haptic feedback, motion tokens.
public struct HKPillButton: View {
    private let title: String
    private let systemImage: String?
    private let action: () -> Void

    public init(_ title: String, systemImage: String? = nil, action: @escaping () -> Void) {
        self.title = title
        self.systemImage = systemImage
        self.action = action
    }

    public var body: some View {
        Button(action: {
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
            action()
        }) {
            HStack(spacing: HKSpacing.sm) {
                if let systemImage {
                    Image(systemName: systemImage)
                }
                Text(title)
                    .font(HKFont.headline)
            }
            .padding(.vertical, HKSpacing.sm + 2)
            .padding(.horizontal, HKSpacing.lg)
            .foregroundStyle(.white)
            .background(HKColor.accentFallback)
            .clipShape(Capsule())
        }
        .buttonStyle(HKPressScaleStyle())
    }
}

/// Reusable press-scale style — any button can opt into this for a
/// consistent "alive" feel across the app.
public struct HKPressScaleStyle: ButtonStyle {
    public init() {}
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(HKMotion.tap, value: configuration.isPressed)
    }
}

#Preview {
    VStack(spacing: 20) {
        HKPillButton("Add Habit", systemImage: "plus") {}
        HKPillButton("Mark Done", systemImage: "checkmark") {}
    }
    .padding()
}
