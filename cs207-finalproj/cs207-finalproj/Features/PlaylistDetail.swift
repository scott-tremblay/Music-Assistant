//
//  PlaylistDetail.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
// edit

import Foundation
import SwiftUI
import UIKit
import SwiftData

struct PlaylistDetail: View {
    @Bindable var playlist: Playlist
    
    var body: some View {
        VStack {

            Artwork(type: .song, url: playlist.coverImageURL,
                    height: 200)
            
            Text(playlist.name)
                .font(.largeTitle)
                .bold()
            Text(playlist.genre)
                .font(.subheadline)
                .italic()
            VStack(alignment: .leading) {
                Text("About")
                    .font(.title2)
                    .fontWeight(.bold)
                    
                TextEditor(text: $playlist.details)
                    .padding()
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                    .border(Color.black)
            }
            
            
            NavigationView {
                List {
                    ForEach(playlist.songs) { song in
                        NavigationLink(destination: SongDetail(song: song)) {
                            Text(song.name)
                        }
                    }
                    .onDelete(perform: { indexSet in
                        playlist.songs.remove(atOffsets: indexSet)
                    })
                }
                .navigationBarTitle("Songs")
            }
            
            Spacer()
        }
        .padding()

    }
    
}

#Preview {
  let previewContainer = ModelData.preview
 
    let descriptor2 = FetchDescriptor<Playlist>(sortBy: [SortDescriptor(\.name)])
    let playlists = try? previewContainer.mainContext.fetch(descriptor2)
    let playlist = playlists!.last!
    
    return NavigationStack { PlaylistDetail(playlist: playlist).modelContainer(previewContainer)
  }
}

