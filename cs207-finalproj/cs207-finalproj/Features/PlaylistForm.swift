//
//  PlaylistForm.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.


import SwiftUI

struct PlaylistForm: View {
    @Binding var data: Playlist.FormData
    
    var body: some View {
        Form{
            TextFieldWithLabel(label: "Name", text: $data.name, prompt: "Name")
            TextFieldWithLabel(label: "Cover Photo URL", text: $data.coverImageURL, prompt: "Cover Photo URL")
//            TextFieldWithLabel(label: "Author", text: $data.author, prompt: "Author")
        }
    }
}

#Preview {
    let preview = PreviewContainer([Playlist.self])
    let data = Binding.constant(Playlist.previewData[0].dataForForm)
    return PlaylistForm(data: data)
        .modelContainer(preview.container)
}
