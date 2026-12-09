import Foundation
import Testing
@testable import PopCorn

@MainActor
struct HomeViewModelTests {
    private func makeSections() -> [MovieCategory: [Movie]] {
        [
            .popular: [Movie.stub(id: 1), Movie.stub(id: 2)],
            .topRated: [Movie.stub(id: 3)],
            .upcoming: [Movie.stub(id: 4)],
            .nowPlaying: [Movie.stub(id: 5)]
        ]
    }

    @Test func startsEmpty() {
        let viewModel = HomeViewModel(service: MockMovieService(result: .success([:])))

        #expect(viewModel.sections.isEmpty)
        #expect(!viewModel.isLoading)
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.featured == nil)
    }

    @Test func loadPopulatesEveryCategory() async {
        let sections = makeSections()
        let service = MockMovieService(result: .success(sections))
        let viewModel = HomeViewModel(service: service)

        await viewModel.load()

        #expect(viewModel.sections == sections)
        #expect(service.callCount == MovieCategory.allCases.count)
        #expect(!viewModel.isLoading)
        #expect(viewModel.errorMessage == nil)
    }

    @Test func loadSetsErrorMessageOnFailure() async {
        let service = MockMovieService(result: .failure(URLError(.notConnectedToInternet)))
        let viewModel = HomeViewModel(service: service)

        await viewModel.load()

        #expect(viewModel.sections.isEmpty)
        #expect(viewModel.errorMessage != nil)
        #expect(!viewModel.isLoading)
    }

    @Test func loadDoesNotRefetchWhenAlreadyLoaded() async {
        let service = MockMovieService(result: .success(makeSections()))
        let viewModel = HomeViewModel(service: service)

        await viewModel.load()
        await viewModel.load()

        #expect(service.callCount == MovieCategory.allCases.count)
    }

    @Test func retryRefetchesAndClearsError() async {
        let service = MockMovieService(result: .failure(URLError(.timedOut)))
        let viewModel = HomeViewModel(service: service)
        await viewModel.load()
        #expect(viewModel.errorMessage != nil)

        service.setResult(.success(makeSections()))
        await viewModel.retry()

        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.sections.count == MovieCategory.allCases.count)
    }

    @Test func retryRefetchesEvenWhenAlreadyLoaded() async {
        let service = MockMovieService(result: .success(makeSections()))
        let viewModel = HomeViewModel(service: service)
        await viewModel.load()

        await viewModel.retry()

        #expect(service.callCount == MovieCategory.allCases.count * 2)
    }

    @Test func featuredIsFirstPopularMovieWithPoster() async {
        let sections: [MovieCategory: [Movie]] = [
            .popular: [
                Movie.stub(id: 1, posterPath: nil),
                Movie.stub(id: 2, posterPath: "/two.jpg"),
                Movie.stub(id: 3, posterPath: "/three.jpg")
            ]
        ]
        let viewModel = HomeViewModel(service: MockMovieService(result: .success(sections)))

        await viewModel.load()

        #expect(viewModel.featured?.id == 2)
    }

    @Test func featuredIsNilWhenNoPopularMovieHasPoster() async {
        let sections: [MovieCategory: [Movie]] = [.popular: [Movie.stub(id: 1, posterPath: nil)]]
        let viewModel = HomeViewModel(service: MockMovieService(result: .success(sections)))

        await viewModel.load()

        #expect(viewModel.featured == nil)
    }
}
