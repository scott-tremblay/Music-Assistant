//
//  MusicKitAPIService.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 3/27/24.
//

import Foundation
import MusicKit

struct MusicKitAPIService: APIClient {
    let session: URLSession = .shared
    
    func fetchAuthorizationRequest() async throws -> MusicAuthorization.Status {
        let status = await MusicAuthorization.request()
        return status
    }
    
    func fetchSong(name: String) async throws -> MusicCatalogSearchResponse {
        var request = MusicCatalogSearchRequest(term: name,
                                                types: [MusicKit.Song.self])
        request.includeTopResults = true
        request.limit = 10
        
        return try await request.response()
    }
    
}

