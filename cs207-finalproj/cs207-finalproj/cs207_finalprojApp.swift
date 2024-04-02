//
//  cs207_finalprojApp.swift
//  cs207-finalproj
//
//  Created by Scott Tremblay on 3/22/24.
//

import SwiftUI
import SwiftData

@main
struct cs207_finalprojApp: App {
    let authorizationLoader = AuthorizationLoader()
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                switch authorizationLoader.state {
                case .idle:
                    Color.clear
                case .loading:
                    ProgressView()
                case .failed(let error):
                    Text("Error \(error.localizedDescription)")
                case .success(let result):
                    
                    switch result {
                    case .authorized:
                        TabContainer()
                            .modelContainer(for: Song.self)
                    default:
                        Text("Permission not authorized")
                    }
                    
                }
            }
            .task {
                await authorizationLoader.loadAuthorizationRequest()
            }
        }
    }
}
