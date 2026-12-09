import Foundation

enum MovieCategory: String, CaseIterable, Identifiable {
    case popular
    case topRated = "top_rated"
    case upcoming
    case nowPlaying = "now_playing"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .popular: "Popular"
        case .topRated: "Top Rated"
        case .upcoming: "Upcoming"
        case .nowPlaying: "Now Playing"
        }
    }
}

protocol MovieServicing: Sendable {
    func movies(for category: MovieCategory) async throws -> [Movie]
}

struct MovieService: MovieServicing {
    private let apiKey = Secrets.tmdbAPIKey
    private let baseURL = "https://api.themoviedb.org/3/movie"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func movies(for category: MovieCategory) async throws -> [Movie] {
        guard var components = URLComponents(string: "\(baseURL)/\(category.rawValue)") else {
            throw URLError(.badURL)
        }
        components.queryItems = [
            URLQueryItem(name: "api_key", value: apiKey),
            URLQueryItem(name: "language", value: "en-US"),
            URLQueryItem(name: "page", value: "1")
        ]
        guard let url = components.url else { throw URLError(.badURL) }

        let (data, response) = try await session.data(from: url)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(MovieResponse.self, from: data).results
    }
}
