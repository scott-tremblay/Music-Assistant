import UIKit
import Foundation
import SwiftData
import SwiftUI
import MusicKit

@Model
class Song: Identifiable{
    var id: UUID =  UUID()
    var name: String
    var artist: String
    var album: String?
    var albumURL: URL?
    var notes: String
    
    @Relationship(inverse: \Playlist.songs)
    var playlists: [Playlist] = []
    
    init(id: UUID = UUID(), name: String, artist: String, album: String? = nil, albumUrl: URL? = nil, notes: String = "") {
        self.id = id
        self.name = name
        self.artist = artist
        self.album = album
        self.notes = notes
        self.albumURL = albumURL
    }
    
    
}

