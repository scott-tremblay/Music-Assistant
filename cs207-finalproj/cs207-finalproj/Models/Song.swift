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
    var genre: String?
    var album: String?
    var albumURL: URL?
    var notes: String
    
    @Relationship(inverse: \Playlist.songs)
    var playlists: [Playlist] = []
    
    init(id: UUID = UUID(), name: String, artist: String, genre: String? = nil, album: String? = nil, albumUrl: URL? = nil, notes: String = "") {
        self.id = id
        self.name = name
        self.artist = artist
        self.genre = genre
        self.album = album
        self.notes = notes
        self.albumURL = albumURL
    }
    
}

extension Song {
    
    static func create(song: MusicKit.Song, context: ModelContext) {
        let ourSong = Song(id: UUID(uuidString: song.id.rawValue) ?? UUID(),
                           name: song.title, artist: song.artistName,
                           genre: song.genreNames.first,
                           album: song.albumTitle,
                           albumUrl: song.artwork?.url(width: 10, height: 10))
        
        context.insert(ourSong)
    }
    
    static let previewData = [
        Song(name: "Banger1", artist: "Luke")
    ]
}

