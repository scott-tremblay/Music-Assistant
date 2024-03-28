//
//  PlaylistDetail.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI

struct PlaylistDetail: View {
    @State private var descriptionText: String = ""
       
       var body: some View {
           VStack {
               Spacer()
               
               Text("Description")
                   .font(.title)
                   .padding()
               
               DescriptionTextBox(descriptionText: $descriptionText)
                   .padding()
                   .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
               
               Spacer()
           }
       }
   }

   struct DescriptionTextBox: View {
       @Binding var descriptionText: String
       
       var body: some View {
           TextEditor(text: $descriptionText)
       }
   }

#Preview {
    PlaylistDetail()
}
