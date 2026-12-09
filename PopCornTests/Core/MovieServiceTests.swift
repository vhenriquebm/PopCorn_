import Foundation
import Testing
@testable import PopCorn

@MainActor
@Suite(.serialized)
struct MovieServiceTests {
    private let service = MovieService(session: URLProtocolStub.makeSession())

    @Test func requestsCategoryEndpointWithExpectedQuery() async throws {
        nonisolated(unsafe) var captured: URLRequest?
        URLProtocolStub.handler = { request in
            captured = request
            let url = try #require(request.url)
            let response = try #require(HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil))
            return (response, Data(#"{"results":[]}"#.utf8))
        }

        _ = try await service.movies(for: .topRated)

        let url = try #require(captured?.url)
        #expect(url.path == "/3/movie/top_rated")
        let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems ?? []
        #expect(items.contains(URLQueryItem(name: "language", value: "en-US")))
        #expect(items.contains(URLQueryItem(name: "page", value: "1")))
        #expect(items.contains { $0.name == "api_key" && $0.value?.isEmpty == false })
    }

    @Test func decodesMoviesFromSuccessfulResponse() async throws {
        let json = """
        {"results":[{"id":1,"title":"A","overview":"o","poster_path":"/a.jpg","backdrop_path":null,"vote_average":6.0}]}
        """
        URLProtocolStub.handler = { request in
            let url = try #require(request.url)
            let response = try #require(HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil))
            return (response, Data(json.utf8))
        }

        let movies = try await service.movies(for: .popular)

        #expect(movies.map(\.id) == [1])
        #expect(movies.first?.posterPath == "/a.jpg")
    }

    @Test(arguments: [301, 401, 404, 500])
    func throwsBadServerResponseForNon2xxStatus(status: Int) async throws {
        URLProtocolStub.handler = { request in
            let url = try #require(request.url)
            let response = try #require(
                HTTPURLResponse(url: url, statusCode: status, httpVersion: nil, headerFields: nil)
            )
            return (response, Data())
        }

        await #expect(throws: URLError.self) {
            try await service.movies(for: .popular)
        }
    }

    @Test func throwsDecodingErrorForMalformedBody() async throws {
        URLProtocolStub.handler = { request in
            let url = try #require(request.url)
            let response = try #require(HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil))
            return (response, Data("not json".utf8))
        }

        await #expect(throws: DecodingError.self) {
            try await service.movies(for: .popular)
        }
    }

    @Test func propagatesTransportErrors() async throws {
        URLProtocolStub.handler = { _ in throw URLError(.notConnectedToInternet) }

        await #expect(throws: URLError.self) {
            try await service.movies(for: .popular)
        }
    }
}
