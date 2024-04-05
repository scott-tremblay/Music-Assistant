//
//  PlaylistAdd.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI
import SwiftData



struct PlaylistAdd: View {
   //THIS PLAYLISTS VARIABLE HAS ERROR BUT JUST SO I CAN BUILD REST 
    var playlists: [Playlist] = [Playlist(name: "test", genre: "Rock")]
    @State private var newPlaylistName: String = ""
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        NavigationView {
            VStack(alignment: .leading) {
                Text("Add to Playlist")
                    .font(.title)
                    .padding(.top)

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        ForEach(Array(playlists), id: \.self) { playlist in
                            Button(action: {
                                // Add song to playlist
                            }) {
                                Text(playlist.name ?? "")
                                    .font(.body)
                            }
                        }
                    }
                    .padding()
                }

                Spacer()

                Button(action: {
                    createNewPlaylist()
                }) {
                    Text("New Playlist")
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                .padding()
            }
            .padding()
            .navigationBarTitle("", displayMode: .inline)
        }
    }

    private func createNewPlaylist() {
        let newPlaylist = Playlist(name: newPlaylistName, genre: "", details: nil, coverImageURL: nil)
 //       viewContext.insert(newPlaylist)
        do {
            try viewContext.save()
        } catch {
            // Handle error
        }
    }
}

#Preview {
    PlaylistAdd()
}
