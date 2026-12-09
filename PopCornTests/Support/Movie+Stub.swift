@testable import PopCorn

extension Movie {
    static func stub(
        id: Int = 1,
        title: String = "Movie",
        overview: String = "Overview",
        posterPath: String? = "/poster.jpg",
        backdropPath: String? = "/backdrop.jpg",
        voteAverage: Double = 7.5
    ) -> Movie {
        Movie(
            id: id,
            title: title,
            overview: overview,
            posterPath: posterPath,
            backdropPath: backdropPath,
            voteAverage: voteAverage
        )
    }
}
