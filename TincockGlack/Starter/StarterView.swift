//
//  StarterView.swift
//  tincockGlack
//
//  Created by User on 12.09.2026.
//

import SwiftUI
import SwiftData



struct StarterView: View {
    @State private var nowProfile: Profile? = nil
    @State var screenManager = ScreenManager()
    @Query var accaunts: [Profile]
    func checkAccs()  -> Bool{
        if accaunts.isEmpty {
            return true
        } else {
            return false
        }
    }
    var body: some View {
        Group {
            switch screenManager.screenState {
            case .login:
                LoginView(screenManager: $screenManager, nowProfile: $nowProfile)
            case .load:
                LaunchScreenView()
            case .registration:
                RegisterView(screenManager: $screenManager, nowProfile: $nowProfile)
            case .home:
                HomeView()
                    .environment(nowProfile!)
            }
        }.task {
            try? await Task.sleep(for: .seconds(5))
            if checkAccs(){
                screenManager.screenState = .registration
            } else{
                screenManager.screenState = .login
            }
        }
    }
}

#Preview {
    let preview = PreviewModel()
    return StarterView()
        .environment(ProfileManager(modelContext: preview.modelContainer.mainContext))
        .modelContainer(preview.modelContainer)
}
