//
//  TopChartLoader.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 4/17/24.
//

import Foundation
import MusicKit

@Observable
class TopChartLoader {
    let apiClient = MusicKitAPIService()
    private(set) var state: LoadingState = .idle
    
    enum LoadingState {
        case idle
        case loading
        case success(data: MusicCatalogChartsResponse)
        case failed(error: Error)
    }
    
    @MainActor
    func loadTopChartsSongs() async {
        self.state = .loading
        do {
            let songs = try await apiClient.fetchTopChart()
            self.state = .success(data: songs)
            
        } catch {
            self.state = .failed(error: error)
        }
    }
}

