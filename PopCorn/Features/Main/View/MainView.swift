import SwiftUI

struct MainView<HomeContent: View>: View {
    let homeContent: HomeContent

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
                Text("Profile")
            }
        }
    }
}

#Preview {
    MainView(homeContent: HomeCoordinator().rootView)
}
