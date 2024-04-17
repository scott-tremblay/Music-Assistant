//
//  PlaylistAdd.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import SwiftData


struct PlaylistAdd: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Binding var song: Song
    @Query(sort: \Playlist.name) var playlists: [Playlist]
    @State var selectedPlaylists: [Playlist] = []
    
    var body: some View {
        Form {
            
            Button("Save Changes") {
                addToPlaylists(playlists: selectedPlaylists)
                selectedPlaylists.removeAll()
            }
            
            let filteredPlaylists = filteredPlaylists(playlists: playlists)
            
            List(filteredPlaylists) {playlist in
                HStack {
                    Artwork(type: .song, url: playlist.coverImageURL)
                    
                    VStack(alignment: .leading) {
                        
                        Text(playlist.name)
                            .font(.headline)
                        Text(playlist.genre)
                            .font(.subheadline)
                        
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        if !selectedPlaylists.contains(playlist) {
                            selectedPlaylists.append(playlist)
                        }
                        else {
                            selectedPlaylists = selectedPlaylists.filter {$0 != playlist}
                        }
                    }) {
                        HStack {
                            Text("Added")
                            Image(systemName: selectedPlaylists.contains(playlist)
                                  ? "checkmark.circle.fill" :
                                    "circle")
                            .foregroundColor(Color.blue)
                        }
                        
                        
                    }
                    
                }
            }
            
        }
    }
    
    func filteredPlaylists(playlists: [Playlist]) -> [Playlist] {
        playlists.filter { playlist in
            !song.playlists.contains(where: { $0 === playlist })
        }
    }
    
    
    func addToPlaylists(playlists: [Playlist]) {
        for playlist in playlists {
            song.playlists.append(playlist)
        }
    }

}

#Preview {
    let previewContainer = ModelData.preview
    let data = Binding.constant(Song.previewData[0])
    return PlaylistAdd(song: data)
        .modelContainer(previewContainer)
}
