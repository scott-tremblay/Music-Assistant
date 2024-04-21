//
//  Artwork.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/2/24.
//

import Foundation
import SwiftUI

struct Artwork: View {
    let type: ArtworkType
    let url: URL?
    var width: CGFloat = 50
    var height: CGFloat = 50
    
    var body: some View {
        switch type {
        case .artist:
            AsyncImage(url: url,
                       content: {song in
                song
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            },
                       placeholder: {
                if url != nil {
                    ProgressView()
                }
                else {
                    Image(systemName: "music.note")
                }
            })
            .frame(width: width, height: height, alignment: .center)
            .cornerRadius(10.0)
        default:
            AsyncImage(url: url,
                       content: {song in
                song
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            },
                       placeholder: {
                if url != nil {
                    ProgressView()
                }
                else {
                    Image(systemName: "music.note")
                }
            })
            .frame(width: width, height: height, alignment: .center)
        }
        
    }
    
    
    enum ArtworkType {
        case song
        case album
        case artist
    }
}
