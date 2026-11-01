//
//  MoneyAccauntDetailsBackgroundView.swift
//  TincockGlack
//
//  Created by User on 05.10.2026.
//

import SwiftUI

struct MoneyAccauntDetailsBackgroundView: View {
    var moneyAccaunt: MoneyAccaunt
    var body: some View {
        ZStack{
            Rectangle()
                .fill(moneyAccaunt.card != nil ? Color(.madvWithCard) : Color(.MADV))
                .frame(maxWidth: .infinity, maxHeight: 340)
                .padding(.horizontal, -40)
                .padding(.top, -40)
                .overlay {
                    Rectangle()
                        .fill(moneyAccaunt.card != nil ? Color(.madvWithCard) : Color(.MADV))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                
                
                
            Rectangle()
                .fill(moneyAccaunt.card != nil ? Color(.madvWithCard) : Color(.MADV))
                .frame(maxWidth: .infinity, maxHeight: 300)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .padding()
               
        }
        .ignoresSafeArea()
        .blur(radius: 14)
    }
}

#Preview {
    MoneyAccauntDetailsBackgroundView(moneyAccaunt: MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"))
}
