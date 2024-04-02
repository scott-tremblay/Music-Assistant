//
//  AuthorizationLoader.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 3/27/24.
//

import Foundation
import MusicKit

@Observable
class AuthorizationLoader {
    let apiClient = MusicKitAPIService()
    private(set) var state: LoadingState = .idle
    
    enum LoadingState {
        case idle
        case loading
        case success(data: MusicAuthorization.Status)
        case failed(error: Error)
    }
    
    @MainActor
    func loadAuthorizationRequest() async {
        self.state = .loading
        do {
            let status = try await apiClient.fetchAuthorizationRequest()
            self.state = .success(data: status)
        } catch {
            self.state = .failed(error: error)
        }
    }
}

