//
//  ArtistLoader.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 3/27/24.
//

import Foundation
import MusicKit

@Observable
class ArtistLoader {
    let apiClient = MusicKitAPIService()
    private(set) var state: LoadingState = .idle
    
    enum LoadingState {
        case idle
        case loading
        case success(data: MusicCatalogSearchResponse)
        case failed(error: Error)
    }
    
    @MainActor
    func loadArtist(name: String) async {
        self.state = .loading
        do {
            let artist = try await apiClient.fetchArtist(artistName: name)
            self.state = .success(data: artist)
        } catch {
            self.state = .failed(error: error)
        }
    }
}
