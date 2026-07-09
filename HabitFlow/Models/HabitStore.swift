import Foundation
import SwiftUI
import Combine

/// Source of truth for habits, persisted as JSON in the app's documents
/// directory. Kept deliberately simple (no CoreData/SwiftData dependency)
/// so the project stays easy to read for a portfolio review — the focus
/// here is UI craft, not persistence architecture.
@MainActor
final class HabitStore: ObservableObject {
    @Published private(set) var habits: [Habit] = []

    private let fileURL: URL

    init() {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        fileURL = documents.appendingPathComponent("habits.json")
        load()
        if habits.isEmpty {
            habits = Self.sampleHabits
        }
    }

    func addHabit(_ habit: Habit) {
        habits.append(habit)
        save()
    }

    func delete(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
        save()
    }

    func toggleToday(for habitID: UUID) {
        guard let index = habits.firstIndex(where: { $0.id == habitID }) else { return }
        let comps = Calendar.current.dateComponents([.year, .month, .day], from: .now)
        if habits[index].completedDates.contains(comps) {
            habits[index].completedDates.remove(comps)
        } else {
            habits[index].completedDates.insert(comps)
        }
        save()
    }

    /// Fraction of habits completed today — feeds the HKProgressRing.
    var todayProgress: Double {
        guard !habits.isEmpty else { return 0 }
        let done = habits.filter { $0.isCompleted(on: .now) }.count
        return Double(done) / Double(habits.count)
    }

    private func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return }
        habits = (try? JSONDecoder().decode([Habit].self, from: data)) ?? []
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(habits) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }

    static let sampleHabits: [Habit] = [
        Habit(name: "Drink water", icon: "drop.fill", colorHex: "3FA9F5"),
        Habit(name: "Read 10 pages", icon: "book.fill", colorHex: "F9A825"),
        Habit(name: "Walk 20 min", icon: "figure.walk", colorHex: "34C77B"),
        Habit(name: "No phone before bed", icon: "moon.fill", colorHex: "9C6ADE")
    ]
}
