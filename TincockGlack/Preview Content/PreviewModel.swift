//
//  PreviewModel.swift
//  tincockGlack
//
//  Created by User on 18.09.2026.
//

import Foundation
import SwiftData
import PhotosUI

@MainActor
struct PreviewModel {
    let modelContainer: ModelContainer
    init() {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        do {
            modelContainer = try ModelContainer(for: Profile.self, configurations: config)
        } catch {
            fatalError("Couldn't create model")
        }
    }
    
    func addPrevAcc() {
        Task {
            let example = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: [])
            modelContainer.mainContext.insert(example)
        }
    }
}
