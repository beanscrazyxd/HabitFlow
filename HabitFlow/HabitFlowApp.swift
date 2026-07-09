import SwiftUI

@main
struct HabitFlowApp: App {
    @StateObject private var store = HabitStore()

    var body: some Scene {
        WindowGroup {
            HabitListView()
                .environmentObject(store)
        }
    }
}
