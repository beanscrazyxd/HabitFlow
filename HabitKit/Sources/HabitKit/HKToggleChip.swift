import SwiftUI

/// A tappable "chip" that toggles between an off and on state, used for
/// marking a habit done for the day. Shows: custom Toggle-like control,
/// state-driven animation, accessibility labeling.
public struct HKToggleChip: View {
    @Binding private var isOn: Bool
    private let label: String

    public init(_ label: String, isOn: Binding<Bool>) {
        self.label = label
        self._isOn = isOn
    }

    public var body: some View {
        Button {
            withAnimation(HKMotion.tap) {
                isOn.toggle()
            }
        } label: {
            HStack(spacing: HKSpacing.sm) {
                ZStack {
                    Circle()
                        .fill(isOn ? HKColor.success : Color(.tertiarySystemFill))
                        .frame(width: 26, height: 26)
                    if isOn {
                        Image(systemName: "checkmark")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(.white)
                            .transition(.scale.combined(with: .opacity))
                    }
                }
                Text(label)
                    .font(HKFont.body)
                    .strikethrough(isOn, color: HKColor.textSecondary)
                    .foregroundStyle(isOn ? HKColor.textSecondary : HKColor.textPrimary)
            }
            .padding(.vertical, HKSpacing.sm)
            .padding(.horizontal, HKSpacing.md)
            .background(HKColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: HKRadius.medium, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
        .accessibilityValue(isOn ? "Completed" : "Not completed")
        .accessibilityAddTraits(.isButton)
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var on = false
        var body: some View {
            HKToggleChip("Drink water", isOn: $on)
                .padding()
        }
    }
    return PreviewWrapper()
}
