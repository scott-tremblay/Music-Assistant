//
//  RecentlyPlayedSongLoader.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/2/24.
//

import Foundation
import MusicKit

@Observable
class RecentlyPlayedSongLoader {
    let apiClient = MusicKitAPIService()
    private(set) var state: LoadingState = .idle
    
    enum LoadingState {
        case idle
        case loading
        case success(data: MusicRecentlyPlayedResponse<MusicKit.Song>)
        case failed(error: Error)
    }
    
    @MainActor
    func loadRecentlyPlayedSongs() async {
        self.state = .loading
        do {
            let recentlyPlayedSongResponse = try await apiClient.fetchRecentlyPlayed()
            self.state = .success(data: recentlyPlayedSongResponse)
        } catch {
            self.state = .failed(error: error)
        }
    }
}

