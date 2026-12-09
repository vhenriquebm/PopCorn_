import Foundation
import Testing
@testable import PopCorn

@MainActor
struct MovieTests {
    @Test func buildsImageURLsFromPaths() {
        let movie = Movie.stub(posterPath: "/p.jpg", backdropPath: "/b.jpg")

        #expect(movie.posterURL?.absoluteString == "https://image.tmdb.org/t/p/w500/p.jpg")
        #expect(movie.largePosterURL?.absoluteString == "https://image.tmdb.org/t/p/w780/p.jpg")
        #expect(movie.backdropURL?.absoluteString == "https://image.tmdb.org/t/p/w780/b.jpg")
    }

    @Test func imageURLsAreNilWithoutPaths() {
        let movie = Movie.stub(posterPath: nil, backdropPath: nil)

        #expect(movie.posterURL == nil)
        #expect(movie.largePosterURL == nil)
        #expect(movie.backdropURL == nil)
    }

    @Test func decodesSnakeCaseResponse() throws {
        let json = """
        {
          "page": 1,
          "results": [
            {
              "id": 42,
              "title": "Some Movie",
              "overview": "A story.",
              "poster_path": "/poster.jpg",
              "backdrop_path": null,
              "vote_average": 8.1
            }
          ]
        }
        """
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        let response = try decoder.decode(MovieResponse.self, from: Data(json.utf8))

        #expect(response.results.count == 1)
        let movie = try #require(response.results.first)
        #expect(movie.id == 42)
        #expect(movie.title == "Some Movie")
        #expect(movie.posterPath == "/poster.jpg")
        #expect(movie.backdropPath == nil)
        #expect(movie.voteAverage == 8.1)
    }
}
