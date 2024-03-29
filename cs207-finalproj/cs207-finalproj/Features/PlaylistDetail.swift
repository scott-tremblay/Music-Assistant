//
//  PlaylistDetail.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import Foundation
import SwiftUI
import UIKit
import SwiftData

struct PlaylistDetail: View {
    @State private var descriptionText: String = ""
    var playlist: Playlist
    var body: some View {
        
        // PLAYLIST COVER PHOTO API CALL
        
        VStack {
            Spacer()
            
            Text("Description")
                .font(.title)
                .padding()
            
            DescriptionTextBox(descriptionText: $descriptionText)
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            
            NavigationView {
                List(playlist.songs) { song in
                    NavigationLink(destination: SongDetail(descriptionText: $descriptionText, song: song, playlists: <#[Playlist]#>)) {
                        Text(song.name)
                    }
                }
                .navigationBarTitle(playlist.name)
            }
            
            Spacer()
        }
    }
}

struct DescriptionTextBox: View {
    @Binding var descriptionText: String
    
    var body: some View {
        TextEditor(text: $descriptionText)
    }
}

#Preview {
    NavigationView {
        PlaylistDetail(playlist: Playlist.previewData[0])
    }
}
