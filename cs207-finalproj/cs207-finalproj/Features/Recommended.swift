//
//  Recommended.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import MusicKit

struct Recommended: View {
    let recentlyPlayedSongsLoader = RecentlyPlayedSongLoader()
    let libraryLoader = LibraryLoader()
    
    var body: some View {
        
        VStack {
            Text("Recommended")
                .font(.title)
            
            Spacer()
            
            VStack(alignment: .leading) {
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
            
            Spacer()
            
            VStack(alignment: .leading) {
                switch libraryLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let randomSongs):
                    RememberTheseView(randomSongs: randomSongs)
                }
            }
            .task {
                await libraryLoader.loadRandomSongsFromLibrary()
            }
        }
        
    }
}





struct RecentlyPlayedView: View {
    let recentlyPlayedSongs: MusicRecentlyPlayedResponse<MusicKit.Song>
    
    var body: some View {
        Text("Listen again")
            .font(.title2)
            .fontWeight(.bold)
        
        List(recentlyPlayedSongs.items) {song in
            HStack {
                
                Artwork(type: .song,
                        url: song.artwork?.url(width: 25, height: 25))
                 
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

struct RememberTheseView: View {
    let randomSongs: MusicLibrarySearchResponse
    
    var rememberTheseSongs: [MusicKit.Song] {
        GetFiveRandomSongsFromLibrary(randomSongsResponse: randomSongs)
    }
    
    var body: some View {
        Text("Remember These?")
            .font(.title2)
            .fontWeight(.bold)
        
        List(rememberTheseSongs) {song in
            HStack {
                
                Artwork(type: .song,
                        url: song.artwork?.url(width: 25, height: 25))
                 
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

func GetFiveRandomSongsFromLibrary(randomSongsResponse: MusicLibrarySearchResponse) -> [MusicKit.Song] {
    var randomSongs: [MusicKit.Song] = []
    
    while randomSongs.count < 5 {
        if let randomSong = randomSongsResponse.songs.randomElement() {
            randomSongs.append(randomSong)
        }
    }
    
    return randomSongs
}

#Preview {
    Recommended()
}
