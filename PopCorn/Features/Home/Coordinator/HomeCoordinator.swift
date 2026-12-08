import SwiftUI

@MainActor
final class HomeCoordinator: Coordinator {
    private let viewModel = HomeViewModel()

    var rootView: some View {
        HomeView(viewModel: viewModel)
    }
}
