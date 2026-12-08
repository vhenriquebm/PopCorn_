import SwiftUI

/// Root coordinator; owns the child coordinators for each feature.
@MainActor
final class AppCoordinator: Coordinator {
    private let homeCoordinator = HomeCoordinator()

    var rootView: some View {
        homeCoordinator.rootView
    }
}
