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
    var body: some Scene {
        WindowGroup {
            TabContainer()
                .modelContainer(for: Song.self)
        }
    }
}
