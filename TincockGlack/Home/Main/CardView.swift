//
//  CardView.swift
//  TincockGlack
//
//  Created by User on 02.10.2026.
//

import SwiftUI

struct CardView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var showDetails = false
    var moneyAccaunt: MoneyAccaunt
    var body: some View {
        if let card = moneyAccaunt.card {
            VStack{
                ZStack(alignment: .topLeading){
                    Image(systemName: "creditcard.fill")
                    
                        .resizable()
                        .frame(width: 204, height: 152)
                        .scaleEffect(x: -1, y: 1)
                        .foregroundStyle(.black)
                        .background{
                            RoundedRectangle(cornerRadius: 28)
                                .fill(.gray)
                        }
                        .padding(.top, 25)
                    VStack(alignment: .leading, spacing: 8){
                        Text("\(moneyAccaunt.cash, format: .number) \(moneyAccaunt.currency.currencySymbol())")
                            .font(Font.custom("Neue Haas Unica W1G", size: 24))
                            .bold()
                            .padding(.bottom, 28)
                        
                        Text("•\(String(card.number.suffix(4)))")
                            .bold()
    
                    Text(moneyAccaunt.name)
                        .bold()
                }
                .padding(.leading, 14)
                .foregroundStyle(.white)
                .frame(width: 204, height: 172, alignment: .leading)
            }
            .padding(.top, 28)
            Spacer()
            VStack(alignment: .leading){
                HStack{
                    Text("Реквизиты")
                    Spacer()
                    Button("Показать"){
                        showDetails.toggle()
                    }
                }
                Text(showDetails ? "\(moneyAccaunt.card!.number)" : "•••• •••• •••• \(String(card.number.suffix(4))) ")
                    .frame(maxWidth: .infinity, maxHeight: 50, alignment: .leading)
                    .foregroundStyle(.gray)
                    .background{
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color("CardViewColor"))
                    }
                HStack{
                    Text(showDetails ? "\(moneyAccaunt.card!.endDate)" : "••/••")
                        .frame(maxWidth: .infinity, maxHeight: 50, alignment: .leading)
                        .background{
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color("CardViewColor"))
                        }
                    Text(showDetails ? "\(moneyAccaunt.card!.cvc)" : "•••")
                        .frame(maxWidth: .infinity, maxHeight: 50, alignment: .leading)
                        .background{
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color("CardViewColor"))
                        }
                }
                .foregroundStyle(.gray)
            }
            .padding(.horizontal, 15)
            .bold()
            .frame(maxWidth: .infinity, maxHeight: 192)
            .background {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color("ServiceItemColor"))
            }
            .shadow(color: .black.opacity(0.15), radius: 12 , x: 0, y: 0)
            Spacer()
        }
            .padding(.horizontal, 22)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.contentBackground)
            .ignoresSafeArea()
        
    }
}
}

#Preview {
    CardView(moneyAccaunt: MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"))
}
