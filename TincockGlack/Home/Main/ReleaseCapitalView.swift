//
//  ReleaseCapitalView.swift
//  TincockGlack
//
//  Created by User on 10.10.2026.
//

import SwiftUI

struct ReleaseCapitalView: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    @State private var selectedCurr = Currency.rub
    @State private var name = ""
    @State private var goal = ""
    var nowProfile: Profile
    var body: some View {
        ZStack{
            VStack{
                Text("Хотите начать копить в Tincock?")
                    .bold()
                    .padding(.top, 15)
                Spacer()
                TextField("Название цели", text: $name)
                    .padding(.vertical, 12)
                       .padding(.horizontal, 16)
                       .background {
                           RoundedRectangle(cornerRadius: 8)
                               .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                       }
                       .frame(width: 300)
                    .padding(.bottom, 9)
                TextField("Итоговая цель", text: $goal)
                    .padding(.vertical, 12)
                       .padding(.horizontal, 16)
                       .background {
                           RoundedRectangle(cornerRadius: 8)
                               .fill(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                       }
                       .frame(width: 300)
                    .padding(.bottom, 9)
                HStack{
                    Text("Выберите валюту: ")
                    Picker("Выберите валюту", selection: $selectedCurr) {
                        ForEach(Currency.allCases) { curr in
                            Text(curr.rawValue)
                        }
                    }
                }
                Button{
                    nowProfile.orderAMoneyAccaunt(cash: 1000, currency: selectedCurr, card: false, name: name, goal: Decimal(string: goal))
                    dismiss()
                } label:{
                    Text("Продолжить")
                }
                .frame(width: 180, height: 50)
                .foregroundStyle(.black)
                .background{
                    RoundedRectangle(cornerRadius: 14)
                        .fill(.lsBackgroundcolor)
                }
                
                Spacer()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("ReleaseCardColor"))
    }
}

#Preview {
    ReleaseCapitalView(nowProfile: Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1500)], transactions: []))
}
