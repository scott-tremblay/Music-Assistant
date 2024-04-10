import UIKit
import Foundation
import SwiftData
import SwiftUI

@Model
class Playlist: Identifiable{
    var id: UUID =  UUID()
    var name: String
    var genre: String
    var details: String
    var coverImageURL: URL?
    
    @Relationship
    var songs: [Song] = []
    
    init(id: UUID = UUID(), name: String, genre: String, details: String = "", coverImageURL: URL? = nil, songs: [Song] = []) {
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
            details: details
        )
    }
    
    static func create(from formData: FormData, context: ModelContext) {
        let playlist = Playlist(id: formData.id, name: formData.genre, genre: formData.genre, details: formData.details, coverImageURL: URL(string: formData.coverImageURL))
        context.insert(playlist)
    }
    
    //Need this for Form preview
    static let previewData = [
        Playlist(name: "playlist1", genre: "hip hop", details: "vintage", coverImageURL: URL(string:"https://education-jrp.s3.amazonaws.com/BookImages/Book-WolfHall.jpg")!)
    ]
}





