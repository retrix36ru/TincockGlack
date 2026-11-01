//
//  HomeView.swift
//  TincockGlack
//
//  Created by User on 25.09.2026.
//

import SwiftUI

struct HomeView: View {
    @State private var tabState: MainTabStates = .main
    var body: some View {
        TabView(selection: $tabState) {
            Tab("Главная", systemImage: "t.circle", value: .main){
                MainView()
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
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    HomeView()
        .environment(nowProfile)
}
