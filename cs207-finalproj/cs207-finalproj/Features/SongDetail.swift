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
    @State private var albumCoverImage: UIImage?
    
    var body: some View {
        NavigationView {
            VStack {
                if let albumCoverImage = albumCoverImage {
                    Image(uiImage: albumCoverImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 200)
                        .padding()
                }
                
                Text("\(song.name) - \(song.artist)")
                    .font(.title)
                    .padding()
                
                ScrollView {
                    VStack {
                        ForEach(playlists) { playlist in
                            NavigationLink(destination: PlaylistDetail(playlist: playlist)) {
                                Text(playlist.name)
                            }
                        }
                    }
                }
                .padding()
                
                Text("Note:")
                    .font(.title)
                    .padding()
                TextEditor(text: $descriptionText)
                    .padding()
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                    .border(Color.gray)
                    .padding()
                
                Spacer()
            }
            .navigationBarTitle(song.name)
            .onAppear {
                fetchAlbumCoverImage()
            }
        }
    }
    
    func fetchAlbumCoverImage() {
        guard let url = song.albumURL else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                // Handle error
                return
            }
            
            DispatchQueue.main.async {
                albumCoverImage = UIImage(data: data)
            }
        }.resume()
    }
}

#Preview {
    let preview = PreviewContainer([Song.self, Playlist.self])
    let song = Song.previewData[0]
    let playlist = Playlist.previewData[0]
    return NavigationStack {
        SongDetail(descriptionText: .constant(""), song: song, playlists: [playlist])
            .modelContainer (preview.container)
    }
        
}
