//
//  PlaylistList.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/9/24.
//

import Foundation
import SwiftUI
import SwiftData

struct PlaylistList: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Playlist.name) var playlists: [Playlist]
    @State private var isPresentingPlaylistForm: Bool = false
    @State private var newPlaylistFormData = Playlist.FormData()
    
    var body: some View {
        Text("Your Playlists")
            .bold()
            .font(.system(size: 30))
        List(playlists) {playlist in
            HStack {
                Artwork(type: .song, url: playlist.coverImageURL)
                
                NavigationLink(destination: PlaylistDetail(playlist: playlist)) {
                    
                    VStack(alignment: .leading) {
                        
                        Text(playlist.name)
                            .font(.headline)
                        Text(playlist.genre)
                            .font(.subheadline)
                        
                    }
                }
            }
            .swipeActions(edge: .trailing) {
                Button(role: .destructive) {
                    modelContext.delete(playlist)
                } label: {
                    Label("Delete", systemImage: "trash")
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("New Playlist") {
                    isPresentingPlaylistForm.toggle()
                }
            }
        }
        .sheet(isPresented: $isPresentingPlaylistForm) {
            NavigationStack {
                PlaylistForm(data: $newPlaylistFormData)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Cancel") { isPresentingPlaylistForm.toggle()
                                newPlaylistFormData = Playlist.FormData()
                            }
                        }
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Save") {
                                Playlist.create(from: newPlaylistFormData, context: modelContext)
                                newPlaylistFormData = Playlist.FormData()
                                isPresentingPlaylistForm.toggle()
                            }
                        }
                    }
                    .navigationTitle("Add Playlist")
            }
        }
        .onAppear {
            if playlists.isEmpty {
                ModelData.startingData(modelContext: modelContext)
            }
        }
    }
}


#Preview {
    return NavigationStack {
        PlaylistList()
            .modelContainer (ModelData.preview)
    }
}

