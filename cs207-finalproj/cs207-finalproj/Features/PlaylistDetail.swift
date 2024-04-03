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
    @State private var descriptionText: String = ""
    var playlist: Playlist
    @State private var playlistImage: UIImage?
    
    var body: some View {
        VStack {
            // Playlist Cover Photo
            if let playlistImage = playlistImage {
                Image(uiImage: playlistImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 200)
                    .padding()
            }
            
            Text(playlist.name)
                .font(.title)
                .padding()
            Text("Genre: \(playlist.genre)")
                .font(.headline)
                .padding()
            
            // Description Textbox
            Text("Description")
                .font(.title)
                .padding()
            TextEditor(text: $descriptionText)
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            
            // Song List
            NavigationView {
                Text("Songs will go here")
//                List(playlist.songs) { song in
//                    NavigationLink(destination: SongDetail(descriptionText: $descriptionText, song: song, playlists: [])) {
//                        Text(song.name)
//                    }
//                }
                .navigationBarTitle(playlist.name)
            }
            
            Spacer()
        }
        .onAppear {
            fetchPlaylistImage()
        }
    }
    
    func fetchPlaylistImage() {
        
        guard let url = playlist.coverImageURL else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                // Handle error
                return
            }
            
            DispatchQueue.main.async {
                playlistImage = UIImage(data: data)
            }
        }.resume()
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

