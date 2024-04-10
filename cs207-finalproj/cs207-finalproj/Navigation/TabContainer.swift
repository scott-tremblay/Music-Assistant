import SwiftUI
import SwiftData

struct TabContainer: View {
    
    var body: some View {
        VStack {
            Spacer()
            TabView {
                NavigationStack {
                    Explore()
                }
                .tabItem {
                    Label("Explore", systemImage: "magnifyingglass")
                }
                
                NavigationStack {
                    Recommended()
                }
                .tabItem {
                    Label("Recommended", systemImage: "magnifyingglass")
                }
                
                NavigationStack {
                    PlaylistList()
                }
                .tabItem {
                    Label("Playlists", systemImage: "book")
                }
                
                NavigationStack {
                    Favorites()
                }
                .tabItem {
                    Label("Favorites", systemImage: "magnifyingglass")
                }
                
                NavigationStack {
                    Search()
                }
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
            }
            .padding(.horizontal)
            HStack(spacing: 0) {
                Spacer()
                Spacer()
                Spacer()
                Spacer()
            }
        }
        .edgesIgnoringSafeArea(.bottom)
    }
}


#Preview {
  TabContainer()
    .modelContainer(ModelData.preview)
}

