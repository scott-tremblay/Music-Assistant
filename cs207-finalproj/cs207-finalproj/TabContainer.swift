import SwiftUI
import SwiftData

struct TabContainer: View {
    
    var body: some View {
        TabView{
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
    }
}

//#Preview {
//    let preview = PreviewContainer([.self])
//    preview.add(items: Book.previewData)
//    return TabContainer()
//        .modelContainer (preview.container)
//}

#Preview {
    TabContainer()
}
