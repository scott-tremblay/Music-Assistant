//
//  SongList.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/16/24.
//

import Foundation
import SwiftUI
import SwiftData

struct SongList: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Song.name) var songs: [Song]
    
    var body: some View {
        Text("Your Songs")
            .bold()
            .font(.system(size: 30))
        List(songs) {song in
            HStack {
                Artwork(type: .song, url: song.albumURL, width: 5, height: 5)
                
                NavigationLink(destination: SongDetail(song: song)) {
                    
                    VStack(alignment: .leading) {
                        
                        Text(song.name)
                            .font(.headline)
                        Text(song.artist)
                            .font(.subheadline)
                        
                    }
                }
            }
            .swipeActions(edge: .trailing) {
                Button(role: .destructive) {
                    modelContext.delete(song)
                } label: {
                    Label("Delete", systemImage: "trash")
                }
            }
        }
        .onAppear {
            if songs.isEmpty {
                ModelData.startingData(modelContext: modelContext)
            }
        }
    }
}

#Preview {
    return NavigationStack {
        SongList()
            .modelContainer (ModelData.preview)
    }
}
