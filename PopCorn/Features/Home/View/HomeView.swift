import SwiftUI

struct HomeView: View {
    let viewModel: HomeViewModel

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let message = viewModel.errorMessage {
                errorView(message)
            } else if viewModel.isLoading && viewModel.sections.isEmpty {
                ProgressView()
                    .tint(.white)
            } else {
                content
            }
        }
        .preferredColorScheme(.dark)
        .task { await viewModel.load() }
    }

    private var content: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 24) {
                if let featured = viewModel.featured {
                    FeaturedHeaderView(movie: featured)
                }

                ForEach(MovieCategory.allCases) { category in
                    if let movies = viewModel.sections[category], !movies.isEmpty {
                        MovieRowView(title: category.title, movies: movies)
                    }
                }
            }
            .padding(.bottom, 32)
        }
        .scrollIndicators(.hidden)
        // Lets the featured image run under the status bar / Dynamic Island.
        .ignoresSafeArea(edges: .top)
    }

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "wifi.exclamationmark")
                .font(.largeTitle)
            Text(message)
                .multilineTextAlignment(.center)
            Button("Try Again") {
                Task { await viewModel.retry() }
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
        }
        .foregroundStyle(.white)
        .padding()
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel())
}
