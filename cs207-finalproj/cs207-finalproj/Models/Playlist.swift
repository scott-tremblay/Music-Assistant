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
    
    init(id: UUID = UUID(), name: String, genre: String, details: String? = nil, coverImageURL: URL? = nil, songs: [Song] = []) {
        self.id = id
        self.name = name
        self.genre = genre
        self.details = details
        self.songs = songs
        self.coverImageURL = coverImageURL
    }
}

extension Playlist {
    struct FormData {
        var id: UUID = UUID()
        var name: String = ""
        var coverImageURL: String = ""
        var genre: String = ""
        var details: String = ""
    }
    
    var dataForForm: FormData {
        FormData(
            id: id,
            name: name,
            coverImageURL: coverImageURL?.absoluteString ?? "",
            genre: genre,
            details: details ?? ""
        )
    }
    
    static func create(from formData: FormData, context: ModelContext) {
        let playlist = Playlist(id: formData.id, name: formData.genre, genre: formData.genre, details: formData.details, coverImageURL: URL(string: formData.coverImageURL))
        context.insert(playlist)
    }
    static let previewData = [
        Playlist(name: "Wolf Hall", genre: "Hilary Mantel", details: "vintage", coverImageURL: URL(string:"https://education-jrp.s3.amazonaws.com/BookImages/Book-WolfHall.jpg")!, songs: [Song(name: "Wolf Hall", artist: "Hilary Mantel", album: "vintage", albumUrl: URL(string:"https://education-jrp.s3.amazonaws.com/BookImages/Book-WolfHall.jpg")!, notes: "test notes")
        
        
        
        
        ])
    ]
}

