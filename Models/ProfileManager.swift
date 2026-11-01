//
//  ProfileManager.swift
//  tincockGlack
//
//  Created by User on 18.09.2026.
//

import Foundation
import SwiftData

@Observable
class ProfileManager {
    private let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    func isNicknameAvailable(nickName: String) -> Bool {
        let descriptor = FetchDescriptor<Profile>(
            predicate: #Predicate { $0.nickName == nickName }
        )
        do {
            let users = try modelContext.fetch(descriptor)
            return users.isEmpty
        } catch {
            print("Fetch failed: \(error)")
            return false
        }
    }
    
    func getModel(nickName: String) -> Profile {
        let descriptor = FetchDescriptor<Profile>(
            predicate: #Predicate { $0.nickName == nickName }
        )
        do {
            let users = try modelContext.fetch(descriptor)
            if users.count > 1 || users.isEmpty {
                print("Fetch failed: БД кривая")
                fatalError("Ошибка с моделью")
            }
            return users[0]
        } catch {
            print("Fetch failed: \(error)")
            fatalError("Ошибка с моделью")
        }
    }
    
    func addAcc(nickname: String, password: String, avatar: Data, sex: Gender) -> Profile?{
        let newAcc = Profile(nickName: nickname, password: password, avatar: avatar, sex: .male, moneyAccaunts: [], transactions: [])
        modelContext.insert(newAcc)
        do {
            try modelContext.save()
        } catch {
            return nil
        }
        return newAcc
    }
    
}
