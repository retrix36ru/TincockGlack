//
//  MoneyAccauntDetailsView.swift
//  TincockGlack
//
//  Created by User on 05.10.2026.
//

import SwiftUI

extension UINavigationController: UIGestureRecognizerDelegate {
    override open func viewDidLoad() {
        super.viewDidLoad()
        interactivePopGestureRecognizer?.delegate = self
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        return viewControllers.count > 1
    }
}


struct MoneyAccauntDetailsView: View {
    @Environment(Profile.self) private var nowProfile
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dismiss) private var dismiss
    var moneyAccaunt: MoneyAccaunt
    let index: Int
    var body: some View {
        ZStack{
            MoneyAccauntDetailsBackgroundView(moneyAccaunt: moneyAccaunt)
            VStack{
                VStack(alignment: .leading){
                    Text(moneyAccaunt.name)
                        .font(Font.custom("Neue Haas Unica W1G", size: 25))
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    Text("\(moneyAccaunt.cash) \(moneyAccaunt.currency.currencySymbol())")
                        .font(Font.custom("Neue Haas Unica W1G", size: 25))
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    Spacer()
                        .frame(height: 38)
                    if let card = moneyAccaunt.card {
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
                    
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Spacer()
                    .frame(height: 38)
                HStack(alignment: .center, spacing: 64){
                    Button{
                        
                    } label: {
                        VStack{
                            Image(systemName: "plus.circle.fill")
                                .imageScale(.large)
                            Text("Пополнить счёт")
                                .frame(width: 112)
                                .font(Font.custom("Neue Haas Unica W1G", size: 16))
                        }
                    }
                    Button{
                        
                    } label: {
                        VStack{
                            Image(systemName: "arrowshape.turn.up.right.circle.fill")
                                .imageScale(.large)
                            Text("Оплатить или перевести")
                                .lineLimit(2)
                                .frame(width: 112)
                                .font(Font.custom("Neue Haas Unica W1G", size: 16))
                        }
                    }

                }
                .frame(maxWidth: .infinity, maxHeight: 100)
                
                .background{
                    RoundedRectangle(cornerRadius: 31)
                        .fill(Color(.serviceItem))
                }
                .shadow(color: .black.opacity(0.15), radius: 12 , x: 0, y: 0)
                HStack{
                    Button{
                        
                    } label: {
                        VStack(alignment: .leading){
                            Text("Все операции")
                                .bold()
                            
                            Text("Трат в сентябре")
                                .font(Font.custom("Neue Haas Unica W1G", size: 15))
                            Text("232 ₽")
                                .font(Font.custom("Neue Haas Unica W1G", size: 15))
                            RoundedRectangle(cornerRadius: 4)
                                .frame(maxWidth: .infinity, maxHeight: 10)
                                .foregroundStyle(.red)
                        }
                        .foregroundStyle(colorScheme == .light ? .black : .white)
                        .padding([.vertical, .horizontal], 12)
                        .frame(width: 160, height: 120, alignment: .leading)
                        .background {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color("ServiceItemColor"))
                        }
                        
                    }
                    Spacer()
                    Button{
                        
                    } label: {
                        VStack(alignment: .leading){
                            Text("Кэшбек")
                                .bold()
                            Text("и бонусы")
                                .bold()
                                .padding(.bottom, 12)
                            HStack{
                                Image(systemName: "cat")
                                Image(systemName: "cat")
                                Image(systemName: "cat")
                            }
                            Spacer()
                        }
                        .foregroundStyle(colorScheme == .light ? .black : .white)
                        .padding([.vertical, .horizontal], 12)
                        .frame(width: 160, height: 120, alignment: .leading)
                        .background {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color("ServiceItemColor"))
                        }
                    }
                    
                }
                .shadow(color: .black.opacity(0.15), radius: 12 , x: 0, y: 0)
                Spacer()
                Button(role: .destructive){
                    nowProfile.destructorAMoneyAccaunt(destruct: moneyAccaunt, index: index)
                    dismiss()
                } label: {
                    Text("Закрыть счёт")
                }
                .frame(maxWidth: .infinity, maxHeight: 52)
                .background{
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(.releaseCard))
                }
            }
            .padding(.horizontal, 18)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button{
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(Font.custom("Neue Haas Unica W1G", size: 18))
                        .fontWeight(.bold)
                        .foregroundStyle(colorScheme == .light ? .black : .white)
                }
            }
            
        }
    }
}

#Preview {
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    MoneyAccauntDetailsView(moneyAccaunt: nowProfile.moneyAccaunts[0], index: 0)
        .environment(nowProfile)
}
