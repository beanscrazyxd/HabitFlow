import SwiftUI
import HabitKit

struct AddHabitView: View {
    @EnvironmentObject private var store: HabitStore
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var icon = "star.fill"

    private let iconOptions = ["star.fill", "drop.fill", "book.fill", "figure.walk", "moon.fill", "heart.fill", "leaf.fill", "dumbbell.fill"]

    var body: some View {
        NavigationStack {
            VStack(spacing: HKSpacing.lg) {
                TextField("Habit name", text: $name)
                    .font(HKFont.body)
                    .padding(HKSpacing.md)
                    .background(HKColor.surface)
                    .clipShape(RoundedRectangle(cornerRadius: HKRadius.medium, style: .continuous))

                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: HKSpacing.md) {
                    ForEach(iconOptions, id: \.self) { symbol in
                        Image(systemName: symbol)
                            .font(.system(size: 22))
                            .frame(width: 52, height: 52)
                            .background(icon == symbol ? HKColor.accentFallback : HKColor.surface)
                            .foregroundStyle(icon == symbol ? .white : HKColor.textPrimary)
                            .clipShape(RoundedRectangle(cornerRadius: HKRadius.medium, style: .continuous))
                            .onTapGesture {
                                withAnimation(HKMotion.tap) { icon = symbol }
                            }
                    }
                }

                Spacer()

                HKPillButton("Add Habit", systemImage: "plus") {
                    guard !name.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                    store.addHabit(Habit(name: name, icon: icon))
                    dismiss()
                }
            }
            .padding(HKSpacing.md)
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    AddHabitView()
        .environmentObject(HabitStore())
}
