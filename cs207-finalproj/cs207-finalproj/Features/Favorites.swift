//
//  Favorites.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI

struct Favorites: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    SectionView(title: "Top 3 Playlists") {
                        Button("Playlist 1") {
                        }
                        Button("Playlist 2") {
                        }
                        Button("Playlist 3") {
                        }
                    }
                    
                    SectionView(title: "Top 5 Artists") {
                        Button("Artist 1") {
                        }
                        Button("Artist 2") {
                        }
                        Button("Artist 3") {
                        }
                        Button("Artist 4") {
                        }
                        Button("Artist 5") {
                        }
                    }
                    
                    SectionView(title: "Top 5 Genres") {
                        Button("Genre 1") {
                        }
                        Button("Genre 2") {
                        }
                        Button("Genre 3") {
                        }
                        Button("Genre 4") {
                        }
                        Button("Genre 5") {
                        }
                    }
                }
                .padding()
            }
            .navigationBarTitle("Favorites")
        }
    }
}

struct SectionView<Content: View>: View {
    let title: String
    let content: () -> Content

    init(title: String, @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
            content()
        }
    }
}

#Preview {
    Favorites()
}
