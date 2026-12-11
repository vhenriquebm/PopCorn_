import SwiftUI

/// Root coordinator; owns the child coordinators for each feature.
@MainActor
final class AppCoordinator: Coordinator {
    private let homeCoordinator = HomeCoordinator()
    private let profileCoordinator = ProfileCoordinator()

    var rootView: some View {
        MainView(
            homeContent: homeCoordinator.rootView,
            profileContent: profileCoordinator.rootView
        )
    }
}
