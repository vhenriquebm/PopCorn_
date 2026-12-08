import SwiftUI

/// A coordinator owns a feature's view model and builds its views.
/// Navigation between features goes through coordinators, never through views.
@MainActor
protocol Coordinator: AnyObject {
    associatedtype Root: View

    @ViewBuilder var rootView: Root { get }
}
