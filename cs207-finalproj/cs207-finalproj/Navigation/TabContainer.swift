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
                    Label("Explore", systemImage: "flame")
                }
                
                NavigationStack {
                    Recommended()
                }
                .tabItem {
                    Label("Recommended", systemImage: "star")
                }
                
                NavigationStack {
                    LibraryContainer()
                }
                .tabItem {
                    Label("Library", systemImage: "book")
                }
                
                NavigationStack {
                    Analytics()
                }
                .tabItem {
                    Label("Analytics", systemImage:  "chart.bar.fill")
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

