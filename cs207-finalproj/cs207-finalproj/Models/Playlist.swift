import UIKit
import Foundation
import SwiftData

@Model
class Playlist: Identifiable{
    var id: UUID =  UUID()
    var name: String
    var genre: String
    var details: String?
    var coverImageURL: URL?
    var songs: [Song]
    
    init(id: UUID = UUID(), name: String, genre: String, details: String? = nil, coverImageUrl: URL? = nil, songs: [Song] = []) {
        self.id = id
        self.name = name
        self.genre = genre
        self.details = details
        self.songs = songs
        self.coverImageURL = coverImageURL
    }
}

