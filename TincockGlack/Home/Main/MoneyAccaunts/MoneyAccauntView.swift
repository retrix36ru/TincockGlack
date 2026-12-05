//
//  MoneyAccauntView.swift
//  TincockGlack
//
//  Created by User on 26.09.2026.
//

import SwiftUI

struct MoneyAccauntView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var isPresentedSheetCardView = false
    var moneyAccaunts: [MoneyAccaunt]
    var body: some View {
        ForEach(
            Array(moneyAccaunts.enumerated()),
            id: \.element
        ) { index,moneyAccaunt in
            NavigationLink{
                MoneyAccauntDetailsView(moneyAccaunt: moneyAccaunt, index: index)
            } label: {
                HStack(alignment: .top){
                    if let _ = moneyAccaunt.card {
                        Image(systemName: "banknote")
                            .resizable()
                            .foregroundStyle(.blue)
                            .frame(width: 45, height: 25)
                    } else {
                        if let goalDecimal = moneyAccaunt.goal{
                            let cashDouble = NSDecimalNumber(decimal: moneyAccaunt.cash).doubleValue
                            let goalDouble = NSDecimalNumber(decimal: goalDecimal).doubleValue
                            let fraquency =  cashDouble / goalDouble
                            ZStack{
                                Circle()
                                    .stroke(.gray.opacity(0.2), lineWidth: 5)
                                Circle()
                                    .trim(from: 0.0, to: fraquency)
                                    .stroke(
                                        .blue, style: StrokeStyle(lineWidth: 5, lineCap: .round)
                                    )
                                Image(systemName: "figure.indoor.soccer")
                                    .foregroundStyle(.blue)
                                    .rotationEffect(.degrees(90))
                            }
                            .frame(width: 50, height: 50)
                            .rotationEffect(.degrees(-90))
                        }
                    }
                    Spacer()
                        .frame(width: 18)
                    VStack(alignment: .leading){
                        HStack{
                            Text("\(moneyAccaunt.cash)")
                            Text(moneyAccaunt.currency.currencySymbol())
                                
                        }
                        .bold()
                        .font(Font.custom("Neue Haas Unica W1G", size: 20))
                        Text("\(moneyAccaunt.name)")
                            .font(Font.custom("Neue Haas Unica W1G", size: 17))
                        if let card = moneyAccaunt.card {
                            Button{
                                isPresentedSheetCardView.toggle()
                            } label: {
                                ZStack(alignment: .trailing){
                                    Image(systemName: "creditcard.fill")
                                        .resizable()
                                        .frame(width: 50, height: 40)
                                        .background{
                                            RoundedRectangle(cornerRadius: 6)
                                                .fill(.gray)
                                        }
                                    Text(String(card.number.suffix(4)))
                                        .foregroundStyle(colorScheme == .light ? .white : .black)
                                        .font(Font.custom("Neue Haas Unica W1G", size: 9))
                                        .frame(alignment: .bottom)
                                }
                            }
                            .sheet(isPresented: $isPresentedSheetCardView) {
                                CardView(moneyAccaunt: moneyAccaunt)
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
       
}

#Preview {
    MoneyAccauntView(moneyAccaunts: [MoneyAccaunt.makeAccumAcc(cash: 150, currency: .rub ,name: "Black", goal: 200)])
}
