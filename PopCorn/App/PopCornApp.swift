import SwiftUI

@main
struct PopCornApp: App {
    @State private var coordinator = AppCoordinator()

    var body: some Scene {
        WindowGroup {
            MainView(homeContent: coordinator.rootView)
        }
    }
}
