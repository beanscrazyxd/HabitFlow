import SwiftUI
import HabitKit

struct HabitListView: View {
    @EnvironmentObject private var store: HabitStore
    @State private var showingAddHabit = false

    var body: some View {
        NavigationStack {
            Group {
                if store.habits.isEmpty {
                    emptyState
                } else {
                    habitList
                }
            }
            .background(HKColor.background)
            .navigationTitle("HabitFlow")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddHabit = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20))
                    }
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView()
            }
        }
    }

    private var habitList: some View {
        ScrollView {
            VStack(spacing: HKSpacing.lg) {
                HKProgressRing(progress: store.todayProgress, label: "Today")
                    .frame(width: 140, height: 140)
                    .padding(.top, HKSpacing.md)

                VStack(spacing: HKSpacing.sm) {
                    ForEach(store.habits) { habit in
                        habitCard(for: habit)
                    }
                }
                .padding(.horizontal, HKSpacing.md)
            }
            .padding(.bottom, HKSpacing.lg)
        }
    }

    private func habitCard(for habit: Habit) -> some View {
        VStack(spacing: 0) {
            NavigationLink {
                HabitDetailView(habit: habit)
            } label: {
                HStack(spacing: HKSpacing.sm) {
                    Image(systemName: habit.icon)
                        .font(.system(size: 20))
                        .foregroundStyle(HKColor.accentFallback)
                        .frame(width: 36, height: 36)
                        .background(HKColor.accentFallback.opacity(0.12))
                        .clipShape(Circle())

                    Text(habit.name)
                        .font(HKFont.body)
                        .foregroundStyle(HKColor.textPrimary)

                    Spacer()

                    if habit.currentStreak > 0 {
                        Text("\(habit.currentStreak)🔥")
                            .font(HKFont.caption)
                            .foregroundStyle(HKColor.textSecondary)
                    }

                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(HKColor.textSecondary.opacity(0.5))
                }
            }
            .buttonStyle(.plain)
            .padding(HKSpacing.md)

            Divider()
                .padding(.horizontal, HKSpacing.md)

            Button {
                withAnimation(HKMotion.tap) {
                    store.toggleToday(for: habit.id)
                }
            } label: {
                HStack {
                    Image(systemName: habit.isCompleted(on: .now) ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(habit.isCompleted(on: .now) ? HKColor.success : HKColor.textSecondary)
                    Text(habit.isCompleted(on: .now) ? "Done today" : "Mark done today")
                        .font(HKFont.caption)
                        .foregroundStyle(habit.isCompleted(on: .now) ? HKColor.success : HKColor.textSecondary)
                    Spacer()
                }
                .padding(.horizontal, HKSpacing.md)
                .padding(.vertical, HKSpacing.sm)
            }
            .buttonStyle(.plain)
            .sensoryFeedback(.success, trigger: habit.isCompleted(on: .now))
        }
        .background(HKColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: HKRadius.large, style: .continuous))
        .shadow(color: .black.opacity(0.04), radius: 8, y: 2)
        .swipeActions(edge: .trailing) {
            Button(role: .destructive) {
                if let index = store.habits.firstIndex(where: { $0.id == habit.id }) {
                    store.delete(at: IndexSet(integer: index))
                }
            } label: {
                Label("Delete", systemImage: "trash")
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: HKSpacing.md) {
            Spacer()
            Image(systemName: "sparkles")
                .font(.system(size: 48))
                .foregroundStyle(HKColor.accentFallback)

            Text("No habits yet")
                .font(HKFont.title)
                .foregroundStyle(HKColor.textPrimary)

            Text("Tap the + button to start tracking your first habit.")
                .font(HKFont.body)
                .foregroundStyle(HKColor.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, HKSpacing.xl)

            Button {
                showingAddHabit = true
            } label: {
                Label("Add Habit", systemImage: "plus")
                    .font(HKFont.body.weight(.semibold))
                    .padding(.horizontal, HKSpacing.lg)
                    .padding(.vertical, HKSpacing.sm)
                    .background(HKColor.accentFallback)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
            }
            .padding(.top, HKSpacing.sm)

            Spacer()
            Spacer()
        }
    }
}

#Preview {
    HabitListView()
        .environmentObject(HabitStore())
}

#Preview("Empty State") {
    HabitListView()
        .environmentObject({
            let store = HabitStore()
            for habit in store.habits {
                if let index = store.habits.firstIndex(where: { $0.id == habit.id }) {
                    store.delete(at: IndexSet(integer: index))
                }
            }
            return store
        }())
}
