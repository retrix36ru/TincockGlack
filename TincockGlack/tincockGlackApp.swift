//
//  tincockGlackApp.swift
//  tincockGlack
//
//  Created by User on 10.09.2026.
//

import SwiftUI
import SwiftData

@main
struct tincockGlackApp: App {
    let container: ModelContainer
    init() {
        container = try! ModelContainer(for: Profile.self)
    }
    var body: some Scene {
        WindowGroup {
            StarterView()
                .environment(ProfileManager(modelContext: container.mainContext))
        }
        .modelContainer(container)
    }
}
