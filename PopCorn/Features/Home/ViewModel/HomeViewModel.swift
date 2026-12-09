import Foundation
import Observation

@Observable
@MainActor
final class HomeViewModel {
    private(set) var sections: [MovieCategory: [Movie]] = [:]
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let service: MovieServicing

    init(service: MovieServicing = MovieService()) {
        self.service = service
    }

    var featured: Movie? {
        sections[.popular]?.first { $0.largePosterURL != nil }
    }

    func load() async {
        guard sections.isEmpty else { return }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let service = service
            let results = try await withThrowingTaskGroup(of: (MovieCategory, [Movie]).self) { group in
                for category in MovieCategory.allCases {
                    group.addTask { (category, try await service.movies(for: category)) }
                }
                var collected: [MovieCategory: [Movie]] = [:]
                for try await (category, movies) in group {
                    collected[category] = movies
                }
                return collected
            }
            sections = results
        } catch {
            errorMessage = "Couldn't load movies. Check your connection and try again."
        }
    }

    func retry() async {
        sections = [:]
        await load()
    }
}
