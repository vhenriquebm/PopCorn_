import Foundation

/// The signed-in user's personal information.
struct UserProfile: Equatable {
    let name: String
    let email: String
    let age: Int
}
