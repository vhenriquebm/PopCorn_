import SwiftUI

@MainActor
final class ProfileCoordinator: Coordinator {
    private let viewModel = ProfileViewModel()

    /// Called when the user confirms logging out. The app has no authentication yet,
    /// so nothing is wired here; set this from `AppCoordinator` once a login flow exists.
    var onLogOut: () -> Void = {}

    var rootView: some View {
        NavigationStack {
            ProfileView(viewModel: viewModel, onLogOut: { [weak self] in self?.onLogOut() })
                .navigationDestination(for: ProfileDestination.self) { destination in
                    self.destinationView(for: destination)
                }
        }
        .preferredColorScheme(.dark)
    }

    @ViewBuilder
    private func destinationView(for destination: ProfileDestination) -> some View {
        switch destination {
        case .personalInfo:
            PersonalInfoView(profile: viewModel.profile)
        }
    }
}
