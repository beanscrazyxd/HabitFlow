import SwiftUI
import HabitKit

struct HabitDetailView: View {
    let habit: Habit
    @State private var rangeSelection = 0

    private var heatmapEntries: [HKStreakHeatmap.Entry] {
        (0..<28).map { i in
            let date = Calendar.current.date(byAdding: .day, value: -i, to: .now) ?? .now
            let intensity: Double = habit.isCompleted(on: date) ? 1.0 : 0.0
            return HKStreakHeatmap.Entry(date: date, intensity: intensity)
        }.reversed()
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: HKSpacing.lg) {
                HStack {
                    Image(systemName: habit.icon)
                        .font(.system(size: 32))
                    VStack(alignment: .leading) {
                        Text(habit.name)
                            .font(HKFont.title)
                        Text("\(habit.currentStreak) day streak")
                            .font(HKFont.caption)
                            .foregroundStyle(HKColor.textSecondary)
                    }
                }

                HKSegmentedPicker(options: ["Week", "Month", "Year"], selection: $rangeSelection)

                Text("Last 28 days")
                    .font(HKFont.headline)
                HKStreakHeatmap(entries: Array(heatmapEntries))
            }
            .padding(HKSpacing.md)
        }
        .background(HKColor.background)
        .navigationTitle(habit.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        HabitDetailView(habit: HabitStore.sampleHabits[0])
    }
}
