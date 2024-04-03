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
    let libraryLoader = LibraryLoader()
    
//    var rememberTheseSongs: [MusicKit.Song] {
//        GetFiveRandomSongsFromLibrary(libraryLoader: libraryLoader)
//    }
    
    var body: some View {
        
        VStack {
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
        
        //RememberTheseView(rememberTheseSongs: rememberTheseSongs)
        
    }
}

//func GetFiveRandomSongsFromLibrary(libraryLoader: LibraryLoader) -> [MusicKit.Song] {
//    var randomSongs: [MusicKit.Song] = []
//    
//        print(randomSongs.count)
//        let alphabet = "abcdefghijklmnopqrstuvwxyz"
//        
//        if let randomLetter = alphabet.randomElement() {
//            Task {
//                await libraryLoader.loadSongFromLibrary(name: randomLetter.description)
//            }
//        }
//        
//        switch libraryLoader.state {
//        case .idle:
//            
//        case .loading:
//            ProgressView()
//        case .failed(let error):
//            break
//        case .success(let randomSongResponse):
//            if let randomSong = randomSongResponse.songs.first {
//                randomSongs.append(randomSong)
//            }
//        }
//    
//    return randomSongs
//}



struct RecentlyPlayedView: View {
    let recentlyPlayedSongs: MusicRecentlyPlayedResponse<MusicKit.Song>
    
    var body: some View {
        Text("Listen again")
            .font(.title)
        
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

struct RememberTheseView: View {
    let rememberTheseSongs: [MusicKit.Song]
    
    var body: some View {
        Text("Remember These?")
            .font(.title)
        
        List(rememberTheseSongs) {song in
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
