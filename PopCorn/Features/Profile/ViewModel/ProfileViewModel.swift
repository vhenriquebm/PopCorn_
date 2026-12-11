import Foundation
import Observation

@Observable
@MainActor
final class ProfileViewModel {
    let profile: UserProfile

    // There is no account backend yet, so the default is placeholder data.
    init(profile: UserProfile = UserProfile(name: "Vitor Marinho", email: "vitor@example.com", age: 30)) {
        self.profile = profile
    }
}
