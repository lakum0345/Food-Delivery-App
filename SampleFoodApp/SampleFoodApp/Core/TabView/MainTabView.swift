import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {                    
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "star")
                }
        }
    }
}


struct HomeView: View {
    
    var body: some View {
        Text("HomeView")
    }
}

struct FavoritesView: View {
    var body: some View {
        Text("FavoritesView")
    }
}


#Preview {
    MainTabView()
}
