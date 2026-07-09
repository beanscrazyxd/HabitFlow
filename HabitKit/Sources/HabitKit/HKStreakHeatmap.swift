import SwiftUI

/// A GitHub-style contribution heatmap showing habit completion over time.
/// Demonstrates: custom Layout-free grid, data-driven color intensity,
/// and a component designed to be dropped into any screen.
public struct HKStreakHeatmap: View {
    /// Each entry is a date with a completion intensity from 0 (none) to 1 (full).
    public struct Entry: Identifiable {
        public let id = UUID()
        public let date: Date
        public let intensity: Double // 0...1

        public init(date: Date, intensity: Double) {
            self.date = date
            self.intensity = intensity
        }
    }

    private let entries: [Entry]
    private let columns: Int

    public init(entries: [Entry], columns: Int = 7) {
        self.entries = entries
        self.columns = columns
    }

    private let cellSize: CGFloat = 14
    private let cellSpacing: CGFloat = 3

    public var body: some View {
        let rows = Int(ceil(Double(entries.count) / Double(columns)))
        VStack(alignment: .leading, spacing: cellSpacing) {
            ForEach(0..<rows, id: \.self) { row in
                HStack(spacing: cellSpacing) {
                    ForEach(0..<columns, id: \.self) { col in
                        let index = row * columns + col
                        if index < entries.count {
                            cell(for: entries[index])
                        } else {
                            Color.clear.frame(width: cellSize, height: cellSize)
                        }
                    }
                }
            }
        }
    }

    private func cell(for entry: Entry) -> some View {
        RoundedRectangle(cornerRadius: 3, style: .continuous)
            .fill(color(for: entry.intensity))
            .frame(width: cellSize, height: cellSize)
            .accessibilityLabel(entry.date.formatted(date: .abbreviated, time: .omitted))
            .accessibilityValue("\(Int(entry.intensity * 100)) percent complete")
    }

    private func color(for intensity: Double) -> Color {
        if intensity <= 0 {
            return HKColor.surface
        }
        return HKColor.success.opacity(0.25 + intensity * 0.75)
    }
}

#Preview {
    let entries = (0..<28).map { i in
        HKStreakHeatmap.Entry(
            date: Calendar.current.date(byAdding: .day, value: -i, to: .now) ?? .now,
            intensity: Double.random(in: 0...1)
        )
    }.reversed()
    return HKStreakHeatmap(entries: Array(entries))
        .padding()
}
