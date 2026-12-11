import SwiftUI

struct MainView<HomeContent: View, ProfileContent: View>: View {
    let homeContent: HomeContent
    let profileContent: ProfileContent

    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                homeContent
            }

            Tab("Search", systemImage: "magnifyingglass") {
                Text("Search")
            }

            Tab("Favorites", systemImage: "heart") {
                Text("Favorites")
            }

            Tab("Profile", systemImage: "person") {
                profileContent
            }
        }
    }
}

#Preview {
    MainView(
        homeContent: HomeCoordinator().rootView,
        profileContent: ProfileCoordinator().rootView
    )
}
