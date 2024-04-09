//
//  LibraryLoader.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/3/24.
//

import Foundation
import MusicKit

@Observable
class LibraryLoader {
    let apiClient = MusicKitAPIService()
    private(set) var state: LoadingState = .idle
    
    enum LoadingState {
        case idle
        case loading
        case success(data: MusicLibrarySearchResponse)
        case failed(error: Error)
    }
    
    @MainActor
    func loadSongFromLibrary(name: String, limit: Int = 10) async {
        self.state = .loading
        do {
            let song = try await apiClient.fetchSongFromLibrary(songName: name, limit: limit)
            self.state = .success(data: song)
        } catch {
            self.state = .failed(error: error)
        }
    }
    
    @MainActor
    func loadRandomSongsFromLibrary() async {
        self.state = .loading
        do {
            let alphabet = "abcdefghijklmnopqrstuvwxyz"
            if let randomLetter = alphabet.randomElement() {
                let songs = try await apiClient.fetchSongFromLibrary(songName: randomLetter.description, limit: 25)
                self.state = .success(data: songs)
            }
        } catch {
            self.state = .failed(error: error)
        }
    }
    
}
