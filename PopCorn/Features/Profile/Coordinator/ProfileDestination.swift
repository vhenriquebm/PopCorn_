import Foundation

/// Screens reachable from the profile. Add a case here to add a new option.
enum ProfileDestination: Hashable, CaseIterable {
    case personalInfo

    var title: String {
        switch self {
        case .personalInfo: "Personal Info"
        }
    }

    var systemImage: String {
        switch self {
        case .personalInfo: "person.text.rectangle"
        }
    }
}
