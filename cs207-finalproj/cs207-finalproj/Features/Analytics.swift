//
//  Analytics.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/21/24.
//

import Foundation
import SwiftUI
import MusicKit

struct Analytics: View {
    @State private var searchText: String = ""
    @State private var sortProperty: SortProperty = .playCount
    let filteredLibrarySongLoader = FilteredLibrarySongLoader()
    let filteredLibraryAlbumLoader = FilteredLibraryAlbumLoader()
    
    
    var body: some View {
        
        VStack {
            Text("Analytics")
                .font(.title)
            
            Text("Search for an artist and see your songs by them.")
            
            Picker(selection: $sortProperty, label: Text("Sort Property")) {
                ForEach(SortProperty.allCases) {sortProperty in
                    Text(sortProperty.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .onChange(of: sortProperty) {
                Task {
                    switch sortProperty {
                    case .releaseDate:
                        await filteredLibraryAlbumLoader.loadFilteredAlbumsFromLibrary(artistName: searchText)
                    default:
                        await filteredLibrarySongLoader.loadFilteredSongsFromLibrary(artistName: searchText, sortProperty: sortProperty)
                    }
                    
                }
            }
            
            HStack {
                TextField("Search", text: $searchText)
                    .padding(7)
                    .padding(.horizontal, 25)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .padding(.horizontal, 10)
                    .disableAutocorrection(true)
                    .onSubmit {
                        if !searchText.isEmpty {
                            Task {
                                switch sortProperty {
                                case .releaseDate:
                                    await filteredLibraryAlbumLoader.loadFilteredAlbumsFromLibrary(artistName: searchText)
                                default:
                                    await filteredLibrarySongLoader.loadFilteredSongsFromLibrary(artistName: searchText, sortProperty: sortProperty)
                                }
                            }
                        }
                    }
                
                Button(action: {
                    self.searchText = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                        .padding(.trailing, 10)
                }
            }
        }
        
        
        VStack(alignment: .leading) {
            switch sortProperty {
            case .releaseDate:
                switch filteredLibraryAlbumLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let data):
                    AlbumAnalyticsDisplay(filteredAlbums: data, searchText: searchText)
                }
            default:
                switch filteredLibrarySongLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let data):
                    SongAnalyticsDisplay(filteredSongs: data, searchText: searchText, sortProperty: sortProperty)
                }
            }
            
        }
    }
}


struct SongAnalyticsDisplay: View {
    let filteredSongs: MusicLibraryResponse<MusicKit.Song>
    let searchText: String
    let sortProperty: Analytics.SortProperty
    
    var body: some View {
        
        Text("Songs by " + searchText)
            .font(.headline)
        Text("Sorted by " + sortProperty.rawValue)
            .font(.subheadline)
        
        List(filteredSongs.items) {song in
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
                
                switch sortProperty {
                case .playCount:
                    if let playCount = song.playCount {
                        Text(playCount.description)
                    }
                    else {
                        Text("N/A")
                    }
                case .dateAdded:
                    if let dateAdded = song.libraryAddedDate {
                        Text(Analytics.formattedDate(date: dateAdded))
                    }
                    else {
                        Text("N/A")
                    }
                case .lastPlayed:
                    if let lastPlayed = song.lastPlayedDate {
                        Text(Analytics.formattedDate(date: lastPlayed))
                    }
                    else {
                        Text("N/A")
                    }
                default:
                    Text("")
                }
                

            }
            
        }
    }
}

struct AlbumAnalyticsDisplay: View {
    let filteredAlbums: MusicLibraryResponse<MusicKit.Album>
    let searchText: String
    
    var body: some View {
        
        Text("Releases by " + searchText)
            .font(.headline)
        Text("Sorted by Release Date")
            .font(.subheadline)
        
        List(filteredAlbums.items) {album in
            HStack {
                Artwork(type: .song,
                        url: album.artwork?.url(width: 25, height: 25))
                 
                VStack(alignment: .leading) {
                    Text(album.title)
                        .font(.title)
                    Text(album.artistName)
                        .font(.footnote)
                }
                .padding()
                
                Spacer()
                
                if let releaseDate = album.releaseDate {
                    Text(Analytics.formattedDate(date: releaseDate))
                }
                else {
                    Text("N/A")
                }
            }
            
        }
    }
}


extension Analytics {
    enum SortProperty: String, CaseIterable, Identifiable {
        var id: Self { self }
        case playCount = "Play Count"
        case dateAdded = "Date Added"
        case lastPlayed = "Last Played"
        case releaseDate = "Release Date"
    }
    
    static func formattedDate(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yyyy"
        return formatter.string(from: date)
    }
}
    

#Preview {
    Analytics()
}
