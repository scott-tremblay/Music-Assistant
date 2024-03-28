//
//  SongDetail.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI

struct SongDetail: View {
    @Binding var descriptionText: String
    var song: Song
    
    var body: some View {
        VStack {
            Spacer()
            
            Text("Description")
                .font(.title)
                .padding()
            
            SongDescriptionTextBox(descriptionText: $descriptionText)
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            
            Spacer()
        }
        .navigationBarTitle(song.name)
    }
}

struct SongDescriptionTextBox: View {
    @Binding var descriptionText: String
    
    var body: some View {
        TextEditor(text: $descriptionText)
    }
}
