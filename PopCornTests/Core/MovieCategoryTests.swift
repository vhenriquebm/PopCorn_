import Testing
@testable import PopCorn

@MainActor
struct MovieCategoryTests {
    @Test(arguments: [
        (MovieCategory.popular, "popular", "Popular"),
        (MovieCategory.topRated, "top_rated", "Top Rated"),
        (MovieCategory.upcoming, "upcoming", "Upcoming"),
        (MovieCategory.nowPlaying, "now_playing", "Now Playing")
    ])
    func exposesEndpointAndTitle(category: MovieCategory, rawValue: String, title: String) {
        #expect(category.rawValue == rawValue)
        #expect(category.id == rawValue)
        #expect(category.title == title)
    }

    @Test func coversAllFourCategories() {
        #expect(MovieCategory.allCases.count == 4)
    }
}
