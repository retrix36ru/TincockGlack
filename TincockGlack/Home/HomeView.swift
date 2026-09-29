//
//  HomeView.swift
//  TincockGlack
//
//  Created by User on 25.09.2026.
//

import SwiftUI

struct HomeView: View {
    @State private var tabState: MainTabStates = .main
    @State var nowProfile: Profile
    var body: some View {
        TabView(selection: $tabState) {
            Tab("Главная", systemImage: "t.circle", value: .main){
                MainView(nowProfile: nowProfile)
            }
            Tab("Платежи", systemImage: "circle.circle.fill", value: .payment){
                PaymentsView()
            }
            Tab("Чат", systemImage: "message.fill", value: .payment){
                ChatView()
            }
        }
    }
}

#Preview {
    HomeView(nowProfile: Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [], transactions: []))
}
