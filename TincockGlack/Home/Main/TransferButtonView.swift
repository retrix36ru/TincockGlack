//
//  TransferButtonView.swift
//  TincockGlack
//
//  Created by User on 02.11.2026.
//

import SwiftUI

struct TransferButtonView: View {
    @Environment(Profile.self) private var nowProfile
    @State private var isPresented = false
    @State private var isShowErrorAlert = false
    @State private var errorModel = ErrorModel(name: "Ошибка", error: "")
    var body: some View {
        Button{
            if !nowProfile.moneyAccaunts.isEmpty{
                isPresented.toggle()
            } else{
                errorModel.name = "Нету счетов"
                errorModel.error = "Откройте счёт, чтобы вы и вам могли отправлять деньги"
                isShowErrorAlert.toggle()
            }
        } label: {
            QuickActionsButtonView(title: "Перевести по телефону", imageName: "arrowshape.turn.up.forward")
        }
        .alert(Text(errorModel.name), isPresented: $isShowErrorAlert, actions: {
            Button("Ok") {}

        }, message: {
            Text(errorModel.error)
        })
        .sheet(isPresented: $isPresented, content: {
            NavigationStack{
                TransferCatalogView()
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar{
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Закрыть"){
                                isPresented.toggle()
                            }
                        }
                        
                        ToolbarItem(placement: .principal) {
                            Text("Перевести")
                                .font(.system(size: 18))
                                .bold()
                            
                        }
                    }
            }
        })
    }
}

#Preview {
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    TransferButtonView()
        .environment(nowProfile)
}
