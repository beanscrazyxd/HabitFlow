import SwiftUI

/// An animated progress ring — the kind of "small polished detail" that
/// signals design craft. Uses a trimmed Circle with a shadow-backed
/// gradient stroke and animates changes to `progress`.
public struct HKProgressRing: View {
    private let progress: Double // 0...1
    private let lineWidth: CGFloat
    private let label: String?

    public init(progress: Double, lineWidth: CGFloat = 12, label: String? = nil) {
        self.progress = min(max(progress, 0), 1)
        self.lineWidth = lineWidth
        self.label = label
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(HKColor.surface, lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(
                        colors: [HKColor.accentFallback, HKColor.success],
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(HKMotion.flow, value: progress)

            VStack(spacing: 0) {
                Text("\(Int(progress * 100))%")
                    .font(HKFont.numeric)
                    .foregroundStyle(HKColor.textPrimary)
                if let label {
                    Text(label)
                        .font(HKFont.caption)
                        .foregroundStyle(HKColor.textSecondary)
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label ?? "Progress")
        .accessibilityValue("\(Int(progress * 100)) percent")
    }
}

#Preview {
    HKProgressRing(progress: 0.68, label: "Today")
        .frame(width: 160, height: 160)
        .padding()
}
