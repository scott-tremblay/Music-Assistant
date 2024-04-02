//
//  YouMightLike.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import MusicKit

struct Recommended: View {
    let recentlyPlayedSongsLoader = RecentlyPlayedSongLoader()
    
    var body: some View {
        VStack {
            Text("Listen again")
                .font(.title)
            
            switch recentlyPlayedSongsLoader.state {
            case .idle:
                Color.clear
            case .loading:
                ProgressView()
            case .failed(let error):
                Text("Error \(error.localizedDescription)")
            case .success(let recentlyPlayedSongs):
                RecentlyPlayedView(recentlyPlayedSongs: recentlyPlayedSongs)
            }
            
        }
        .task {
            await recentlyPlayedSongsLoader.loadRecentlyPlayedSongs()
        }
    }
}

struct RecentlyPlayedView: View {
    let recentlyPlayedSongs: MusicRecentlyPlayedResponse<MusicKit.Song>
    
    var body: some View {
        List(recentlyPlayedSongs.items) {song in
            HStack {
                
                Artwork(type: .song,
                        url: song.artwork?.url(width: 50, height: 50),
                        width: 50, height: 50)
                 
                VStack(alignment: .leading) {
                    Text(song.title)
                        .font(.title)
                    Text(song.artistName)
                        .font(.footnote)
                }
                .padding()
            }
        }
    }
}

#Preview {
    Recommended()
}
