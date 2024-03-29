//
//  SongDetail.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import Foundation
import SwiftUI
import UIKit
import SwiftData

struct SongDetail: View {
    @Binding var descriptionText: String
    var song: Song
    var playlists: [Playlist]
    @State private var selectedPlaylist: Playlist?
    
    var body: some View {
        NavigationStack {
            VStack {
                
                
                // NEED TO PUT THE API CALL FOR IMAGE HERE AT TOP
                
                Spacer()
                
                Text("@User name")
                    .font(.title)
                    .padding()
                
                SongDescriptionTextBox(descriptionText: $descriptionText)
                    .padding()
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                
                if let selectedPlaylist = selectedPlaylist {
                    NavigationLink(destination: PlaylistDetail(playlist: selectedPlaylist)) {
                        Text("View Playlist")
                    }
                } else {
                    Text("This song is not in any playlists.")
                }
                
                Spacer()
            }
            .navigationBarTitle(song.name)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        ForEach(playlists) { playlist in
                            Button(action: {
                                selectedPlaylist = playlist
                            }) {
                                Text(playlist.name)
                            }
                        }
                    } label: {
                        Image(systemName: "list.bullet")
                    }
                }
            }
        }
    }
}

struct SongDescriptionTextBox: View {
    @Binding var descriptionText: String
    
    var body: some View {
        TextEditor(text: $descriptionText)
    }
}

#Preview {
    SongDetail(descriptionText: .constant(""), song: Song.previewData[0], playlists: Playlist.previewData)
}
