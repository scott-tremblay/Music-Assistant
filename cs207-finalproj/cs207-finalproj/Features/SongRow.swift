//
//  SongRow.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/17/24.
//

import Foundation
import SwiftUI
import MusicKit
import SwiftData


struct SongRow: View {
    @Environment(\.modelContext) private var modelContext
    @State var alreadyAdded: Bool
    var song: MusicKit.Song
    
    var body: some View {
        HStack {
            
            Artwork(type: .song,
                    url: song.artwork?.url(width: 25, height: 25))
             
            VStack(alignment: .leading) {
                Text(song.title)
                    .font(.title)
                Text(song.artistName)
                    .font(.footnote)
            }
            .padding()
            
            Spacer()

            Button(action: {
                if !alreadyAdded {
            
                    Song.create(song: song, context: modelContext)
                    
                    alreadyAdded.toggle()
                }
            }) {
                HStack {
                    Image(systemName: !alreadyAdded
                          ? "plus" :
                            "checkmark.circle.fill")
                    .foregroundColor(Color.blue)
                }
            }
        }
    }
}
