import Foundation

struct Movie: Identifiable, Decodable, Hashable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let voteAverage: Double

    var posterURL: URL? {
        posterPath.flatMap { URL(string: "https://image.tmdb.org/t/p/w500\($0)") }
    }

    var largePosterURL: URL? {
        posterPath.flatMap { URL(string: "https://image.tmdb.org/t/p/w780\($0)") }
    }

    var backdropURL: URL? {
        backdropPath.flatMap { URL(string: "https://image.tmdb.org/t/p/w780\($0)") }
    }
}

struct MovieResponse: Decodable {
    let results: [Movie]
}
