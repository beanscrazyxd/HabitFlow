import Foundation

/// A single habit the user is tracking.
struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var icon: String // SF Symbol name
    var colorHex: String
    var completedDates: Set<DateComponents> // day-level granularity

    init(id: UUID = UUID(), name: String, icon: String = "star.fill", colorHex: String = "F95A52") {
        self.id = id
        self.name = name
        self.icon = icon
        self.colorHex = colorHex
        self.completedDates = []
    }

    /// Whether this habit was completed on the given date.
    func isCompleted(on date: Date) -> Bool {
        let comps = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return completedDates.contains(comps)
    }

    /// Current streak length counting back from today.
    var currentStreak: Int {
        var streak = 0
        var day = Date()
        let calendar = Calendar.current
        while isCompleted(on: day) {
            streak += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }
        return streak
    }
}
