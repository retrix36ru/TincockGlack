//
//  MoneyAccauntView.swift
//  TincockGlack
//
//  Created by User on 26.09.2026.
//

import SwiftUI

struct MoneyAccauntView: View {
    @Environment(\.colorScheme) private var colorScheme
    var moneyAccaunts: [MoneyAccaunt]
    var body: some View {
        ForEach(moneyAccaunts){ moneyAccaunt in
            Button{
                print()
            } label: {
                HStack(alignment: .top){
                    if let _ = moneyAccaunt.card {
                        Image(systemName: "banknote")
                            .resizable()
                            .foregroundStyle(.blue)
                            .frame(width: 45, height: 25)
                    } else {
                        Image(systemName: "bahtsign.bank.building.fill")
                            .resizable()
                            .foregroundStyle(.blue)
                            .frame(width: 46, height: 46)
                    }
                    VStack(alignment: .leading){
                        HStack{
                            Text("\(moneyAccaunt.cash)")
                            Text(currencySymbol(for: moneyAccaunt.currency))
                                
                        }
                        .bold()
                        .font(Font.custom("Neue Haas Unica W1G", size: 20))
                        Text("\(moneyAccaunt.name)")
                            .font(Font.custom("Neue Haas Unica W1G", size: 17))
                        if let card = moneyAccaunt.card {
                            ZStack(alignment: .trailing){
                                Image(systemName: "creditcard.fill")
                                    .resizable()
                                    .frame(width: 50, height: 40)
                                    .background{
                                        RoundedRectangle(cornerRadius: 6)
                                            .fill(.gray)
                                    }
                                Text(card.number[card.number.index(card.number.startIndex, offsetBy: 14)...card.number.index(card.number.startIndex, offsetBy: 18)])
                                    .foregroundStyle(colorScheme == .light ? .white : .black)
                                    .font(Font.custom("Neue Haas Unica W1G", size: 9))
                                    .frame(alignment: .bottom)
                            }
                        }
                        Spacer()
                    }
                }
                .foregroundStyle(colorScheme == .light ? .black : .white)
                .padding([.vertical, .horizontal], 22)
                .frame(width: 360, height: moneyAccaunt.card != nil ? 120 : 100, alignment: .leading)
                .background {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(colorScheme == .light ? .white : Color(red: 0.098, green: 0.098, blue: 0.098))
                }
                .shadow(color: .black.opacity(0.15), radius: 12 , x: 0, y: 0)
            }

            
        }

        
    }
        
    private func currencySymbol(for currency: Currency) -> String {
        switch currency {
        case .rub: return "₽"
        case .usd: return "$"
        case .uah: return "₴"
        case .eur: return "€"
        }
    }
       
}

#Preview {
    MoneyAccauntView(moneyAccaunts: [MoneyAccaunt(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black")])
}
