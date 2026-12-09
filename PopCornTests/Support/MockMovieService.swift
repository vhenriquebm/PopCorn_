import Foundation
@testable import PopCorn

/// Test double for `MovieServicing`. Thread-safe because the view model calls it from a task group.
final class MockMovieService: MovieServicing, @unchecked Sendable {
    private let lock = NSLock()
    private var _callCount = 0
    private var _result: Result<[MovieCategory: [Movie]], Error>

    init(result: Result<[MovieCategory: [Movie]], Error>) {
        _result = result
    }

    var callCount: Int {
        lock.withLock { _callCount }
    }

    func setResult(_ result: Result<[MovieCategory: [Movie]], Error>) {
        lock.withLock { _result = result }
    }

    func movies(for category: MovieCategory) async throws -> [Movie] {
        let result = lock.withLock {
            _callCount += 1
            return _result
        }
        return try result.get()[category] ?? []
    }
}
