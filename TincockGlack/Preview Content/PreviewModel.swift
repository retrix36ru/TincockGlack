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
    
    func addLotOfAcc() {
        Task {
            let example = Profile(nickName: "Алёша", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: [])
            example.orderAMoneyAccaunt(cash: 150, currency: .rub, card: true, name: "sosal")
            modelContainer.mainContext.insert(example)
            let example2 = Profile(nickName: "Машка", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: [])
            example2.orderAMoneyAccaunt(cash: 150, currency: .rub, card: true, name: "sosal")
            modelContainer.mainContext.insert(example2)
            let example3 = Profile(nickName: "Насънка", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: [])
            example3.orderAMoneyAccaunt(cash: 150, currency: .rub, card: true, name: "sosal")
            modelContainer.mainContext.insert(example3)
            let example4 = Profile(nickName: "Максим", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: [])
            example4.orderAMoneyAccaunt(cash: 150, currency: .rub, card: true, name: "sosal")
            modelContainer.mainContext.insert(example4)
            let example5 = Profile(nickName: "Друн", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: [])
            example5.orderAMoneyAccaunt(cash: 150, currency: .rub, card: true, name: "sosal")
            modelContainer.mainContext.insert(example5)
        }
    }
}
