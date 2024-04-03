//
//  SongLoader.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 3/27/24.
//

import Foundation
import MusicKit

@Observable
class SongLoader {
    let apiClient = MusicKitAPIService()
    private(set) var state: LoadingState = .idle
    
    enum LoadingState {
        case idle
        case loading
        case success(data: MusicCatalogSearchResponse)
        case failed(error: Error)
    }
    
    @MainActor
    func loadSong(name: String) async {
        self.state = .loading
        do {
            let song = try await apiClient.fetchSong(songName: name)
            self.state = .success(data: song)
        } catch {
            self.state = .failed(error: error)
        }
    }
    
    
}

