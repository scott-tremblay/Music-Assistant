//
//  Recommended.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import MusicKit
import SwiftData

struct Recommended: View {
    @Query(sort: \Song.name) var alreadyAddedSongs: [Song]
    let recentlyPlayedSongsLoader = RecentlyPlayedSongLoader()
    let libraryLoader = LibraryLoader()
    
    var body: some View {
        
        
        VStack {
            
            Text("Recommended")
                .font(.title)
            Text(alreadyAddedSongs.count.description)
            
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
                    RecentlyPlayedView(recentlyPlayedSongs: recentlyPlayedSongs,
                    alreadyAddedSongs: alreadyAddedSongs)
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
                    RememberTheseView(randomSongs: randomSongs,
                                      alreadyAddedSongs: alreadyAddedSongs)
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
    var alreadyAddedSongs: [Song]
    
    var body: some View {
        Text("Listen again")
            .font(.title2)
            .fontWeight(.bold)
        
        List(recentlyPlayedSongs.items) {song in
            
            SongRow(alreadyAdded: alreadyAdded(song: song, songs: alreadyAddedSongs), song: song)
        }
    }
}

struct RememberTheseView: View {
    let randomSongs: MusicLibrarySearchResponse
    var alreadyAddedSongs: [Song]
    
    var rememberTheseSongs: [MusicKit.Song] {
        GetFiveRandomSongsFromLibrary(randomSongsResponse: randomSongs)
    }
    
    var body: some View {
        Text("Remember These?")
            .font(.title2)
            .fontWeight(.bold)
        
        List(rememberTheseSongs) {song in
            SongRow(alreadyAdded: alreadyAdded(song: song, songs: alreadyAddedSongs), song: song)
        }
    }
}

struct SongRow: View {
    @Environment(\.modelContext) private var modelContext
    @State var alreadyAdded: Bool
    var song: MusicKit.Song
    
    var body: some View {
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
            
            Spacer()

            Button(action: {
                if !alreadyAdded {
                    Song.create(song: song, context: modelContext)
                    
                    alreadyAdded.toggle()
                    
                }
            }) {
                HStack {
                    Image(systemName: !alreadyAdded
                          ? "plus" :
                            "checkmark.circle.fill")
                    .foregroundColor(Color.blue)
                }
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

func alreadyAdded(song: MusicKit.Song, songs: [Song]) -> Bool {
    for addedSong in songs {
        
        if addedSong.name == song.title && addedSong.artist == song.artistName {
            return true
        }
    }
    return false
}

#Preview {
    Recommended()
}
