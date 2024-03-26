import UIKit
import Foundation
import SwiftData

@Model
class Song: Identifiable{
    var id: UUID =  UUID()
    var name: String
    var artist: String
    var album: String?
    var albumURL: URL?
    var notes: String?
    
    init(id: UUID = UUID(), name: String, artist: String, album: String? = nil, albumUrl: URL? = nil, notes: String = "") {
        self.id = id
        self.name = name
        self.artist = artist
        self.album = album
        self.albumURL = albumURL
        self.notes = notes
    }
}
