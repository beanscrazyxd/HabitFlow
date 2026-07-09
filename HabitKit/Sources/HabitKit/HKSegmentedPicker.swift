import SwiftUI

/// A custom segmented picker with a sliding selection indicator —
/// replaces the system SegmentedControl with something that has more
/// personality while staying platform-familiar.
public struct HKSegmentedPicker: View {
    private let options: [String]
    @Binding private var selection: Int
    @Namespace private var namespace

    public init(options: [String], selection: Binding<Int>) {
        self.options = options
        self._selection = selection
    }

    public var body: some View {
        HStack(spacing: 4) {
            ForEach(options.indices, id: \.self) { index in
                Text(options[index])
                    .font(HKFont.caption)
                    .foregroundStyle(selection == index ? .white : HKColor.textPrimary)
                    .padding(.vertical, HKSpacing.xs + 2)
                    .frame(maxWidth: .infinity)
                    .background {
                        if selection == index {
                            Capsule()
                                .fill(HKColor.accentFallback)
                                .matchedGeometryEffect(id: "segment", in: namespace)
                        }
                    }
                    .onTapGesture {
                        withAnimation(HKMotion.tap) {
                            selection = index
                        }
                    }
            }
        }
        .padding(4)
        .background(HKColor.surface)
        .clipShape(Capsule())
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var selection = 0
        var body: some View {
            HKSegmentedPicker(options: ["Week", "Month", "Year"], selection: $selection)
                .padding()
        }
    }
    return PreviewWrapper()
}
