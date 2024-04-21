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
    
    func fetchFilteredLibrarySong(artistName: String, sortProperty: Analytics.SortProperty) async throws -> MusicLibraryResponse<MusicKit.Song> {
            var request = MusicLibraryRequest<MusicKit.Song>()
            
            request.filter(matching: \LibrarySongFilter.artistName, contains: artistName)
            
            switch sortProperty {
            case .playCount:
                request.sort(by: \LibrarySongSortProperties.playCount, ascending: false)
            case .dateAdded:
                request.sort(by: \LibrarySongSortProperties.libraryAddedDate, ascending: false)
            case .lastPlayed:
                request.sort(by: \LibrarySongSortProperties.lastPlayedDate, ascending: false)
            default:
                break
            }
            
            return try await request.response()
        }
        
        func fetchFilteredLibraryAlbum(artistName: String) async throws -> MusicLibraryResponse<MusicKit.Album> {
            var request = MusicLibraryRequest<MusicKit.Album>()
            
            request.filter(matching: \LibraryAlbumFilter.artistName, contains: artistName)
            
            request.sort(by: \LibraryAlbumSortProperties.releaseDate, ascending: false)
            
            return try await request.response()
        }

    
}


