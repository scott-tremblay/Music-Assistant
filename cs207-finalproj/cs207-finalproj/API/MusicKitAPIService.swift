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
    
    func fetchSong(songName: String) async throws -> MusicCatalogSearchResponse {
        var request = MusicCatalogSearchRequest(term: songName,
                                                types: [MusicKit.Song.self,
                                                        Album.self,
                                                        Artist.self])
        request.includeTopResults = true
        request.limit = 10
        
        return try await request.response()
    }
    
    func fetchSongFromLibrary(songName: String, limit: Int = 10) async throws -> MusicLibrarySearchResponse {
        var request = MusicLibrarySearchRequest(term: songName, types: [MusicKit.Song.self,
                                                                        Album.self,
                                                                        Artist.self])
        
        request.includeTopResults = true
        request.limit = limit
        
        return try await request.response()
    }
    
    
    func fetchArtist(artistName: String) async throws -> MusicCatalogSearchResponse {
        var request = MusicCatalogSearchRequest(term: artistName,
                                               types: [Artist.self])
        request.includeTopResults = true
        request.limit = 10
        
        return try await request.response()
    }
    
    func fetchRecentlyPlayed() async throws -> MusicRecentlyPlayedResponse<MusicKit.Song> {
        var request = MusicRecentlyPlayedRequest<MusicKit.Song>()
        
        request.limit = 5
        return try await request.response()
    }
    
    func fetchTopChart() async throws -> MusicCatalogChartsResponse {
        var request = MusicCatalogChartsRequest(kinds: [.dailyGlobalTop, .cityTop, .mostPlayed], types: [MusicKit.Song.self])
        
        request.limit = 10
        return try await request.response()
    }
    
}


