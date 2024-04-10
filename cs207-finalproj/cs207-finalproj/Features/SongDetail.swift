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
    @Bindable var song: Song
    
    var body: some View {
        VStack {
            
            Artwork(type: .song, url: song.albumURL,
                    height: 200)
            
            Text(song.name)
                .font(.largeTitle)
            Text(song.artist)
                .font(.subheadline)
                .italic()
            
            VStack(alignment: .leading) {
                Text("About")
                    .font(.title2)
                    .fontWeight(.bold)
                    
                TextEditor(text: $song.notes)
                    .padding()
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                    .border(Color.black)
            }
            
            VStack(alignment: .leading) {
                
                NavigationView {
                    List(song.playlists) {playlist in
                        NavigationLink(destination: PlaylistDetail(playlist: playlist)) {
                            Text(playlist.name)
                        }
                    }
                    .navigationBarTitle("Playlists")
                }
                
            }
            
        }
        
    }
    
}


#Preview {
  let previewContainer = ModelData.preview
  let descriptor1 = FetchDescriptor<Song>(sortBy: [SortDescriptor(\.name)])
  let songs = try? previewContainer.mainContext.fetch(descriptor1)
  let song = songs!.last!
    let descriptor2 = FetchDescriptor<Playlist>(sortBy: [SortDescriptor(\.name)])
    let playlists = try? previewContainer.mainContext.fetch(descriptor2)
    //let playlist = playlists!.last!
    
    return NavigationStack { SongDetail(song: song).modelContainer(previewContainer)
  }
}

