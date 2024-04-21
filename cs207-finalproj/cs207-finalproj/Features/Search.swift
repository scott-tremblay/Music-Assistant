//
//  Search.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import MusicKit
import SwiftData

struct Search: View {
    @Query(sort: \Song.name) var alreadyAddedSongs: [Song]
    @State private var searchText: String = ""
    @State private var searchType: SearchType = .catalog
    let searchLoader = SongLoader()
    let libraryLoader = LibraryLoader()
    
    var body: some View {
        
        VStack {
            Text("Search for a song")
                .font(.title)
            
            Picker(selection: $searchType, label: Text("Search Type")) {
                ForEach(SearchType.allCases) {searchType in
                    Text(searchType.rawValue)
                }
            }
            .pickerStyle(.segmented)
            .onChange(of: searchType) {
                            Task {
                                switch searchType {
                                case .catalog:
                                    await searchLoader.loadSong(name: searchText)
                                case .library:
                                    await libraryLoader.loadSongFromLibrary(name: searchText)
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
                                switch searchType {
                                case .catalog:
                                    await searchLoader.loadSong(name: searchText)
                                case .library:
                                    await libraryLoader.loadSongFromLibrary(name: searchText)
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
            
            switch searchType {
            case .catalog:
                switch searchLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let searchedSongs):
                    SearchDisplay(searchedSongs: searchedSongs.songs,
                                  searchText: searchText,
                    alreadyAddedSongs: alreadyAddedSongs)
                }
            case .library:
                switch libraryLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let searchedSongs):
                    SearchDisplay(searchedSongs: searchedSongs.songs,
                                  searchText: searchText,
                                  alreadyAddedSongs: alreadyAddedSongs)
                }
            }
            
            
        }
        
    }
}

struct SearchDisplay: View {
    let searchedSongs: MusicItemCollection<MusicKit.Song>
    let searchText: String
    var alreadyAddedSongs: [Song]
    
    var body: some View {
        Text("Search results for: \(searchText)")
            .padding()
        
        List(searchedSongs) {song in
            SongRow(alreadyAdded: isAlreadyAdded(song: song, songs: alreadyAddedSongs), song: song)
            
        }
    }
}

extension Search {
    enum SearchType: String, CaseIterable, Identifiable {
        var id: Self { self }
        case catalog = "Apple Music"
        case library = "Library"
    }
}


struct Search_Previews: PreviewProvider {
    static var previews: some View {
        Search()
    }
}
