//
//  modelData.swift
//  cs207-finalproj
//
//  Created by Lucas Bulczynski on 4/2/24.
//

import Foundation
import SwiftData
import UIKit

class ModelData {
    static func startingData(modelContext: ModelContext) {
        let playlist1 = Playlist(name: "playlist1", genre: "hip hop", details: "vintage", coverImageURL: URL(string:"https://education-jrp.s3.amazonaws.com/BookImages/Book-WolfHall.jpg")!)
        let song1 = Song(name: "Wolf Hall", artist: "Hilary Mantel", album: "vintage", albumUrl: URL(string:"https://education-jrp.s3.amazonaws.com/BookImages/Book-WolfHall.jpg")!, notes: "test notes")
        let song2 = Song(name: "Wolf Hall2", artist: "Hilary Mantel 2", album: "vintage 2", albumUrl: URL(string:"https://education-jrp.s3.amazonaws.com/BookImages/Book-WolfHall.jpg")!, notes: "test notes 2")
        
        modelContext.insert(playlist1)
        playlist1.songs = [song1, song2]
    }
    
    @MainActor
    static var preview: ModelContainer {
        let container = try! ModelContainer(for: Playlist.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        ModelData.startingData(modelContext: container.mainContext)
        return container
    }
}
