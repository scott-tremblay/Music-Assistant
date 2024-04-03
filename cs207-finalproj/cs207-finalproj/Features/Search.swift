//
//  Search.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 3/26/24.
//

import SwiftUI

struct SearchBar: View {
    @Binding var searchText: String
    
    var body: some View {
        HStack {
            TextField("Search", text: $searchText)
                .padding(7)
                .padding(.horizontal, 25)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .padding(.horizontal, 10)
            
            Button(action: {
                self.searchText = ""
            }) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.gray)
                    .padding(.trailing, 10)
            }
        }
    }
}

struct Search: View {
    @State private var searchText: String = ""
    
    var body: some View {
        VStack {
            SearchBar(searchText: $searchText)
                .padding(.top)
            
            Text("Search results for: \(searchText)")
                .padding()
            
            Spacer(minLength: 0)
        }
    }
}

struct Search_Previews: PreviewProvider {
    static var previews: some View {
        Search()
    }
}
