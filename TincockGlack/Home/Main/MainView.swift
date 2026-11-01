//
//  WelcomeView.swift
//  tincockGlack
//
//  Created by User on 12.09.2026.
//

import SwiftUI

struct MainView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(Profile.self) var nowProfile
    @State private var searchText: String = ""
    @State private var isPresentedSheetRealseCardView = false
    @State private var isPresentedSheetRealseCapitalView = false
    private let cornerRadiusServiceItems: CGFloat = 20
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading, spacing: 8){
                ScrollView(showsIndicators: false){
                    Button {
                        
                    } label: {
                        HStack(alignment: .center, spacing: 0){
                            nowProfile.avatarImage(colorScheme: colorScheme)
                                .frame(width: 35,height: 35)
                                .padding([.leading, .trailing], 5)
                            HStack(alignment: .lastTextBaseline, spacing: 0){
                                Text("\(nowProfile.nickName)")
                                    .font(Font.custom("Neue Haas Unica W1G", size: 25))
                                    .fontWeight(.bold)
                                    .foregroundStyle(colorScheme == .light ? .black : .white)
                                
                                Image(systemName: "chevron.right")
                                    .font(Font.custom("Neue Haas Unica W1G", size: 18))
                                    .fontWeight(.bold)
                                    .foregroundStyle(colorScheme == .light ? .black : .white)
                            }
                            Spacer()
                        }
                        .frame(width: .infinity, height: 25)
                        .padding(.top, 50)
                    }
                    .padding(.bottom, 12)
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(.gray)
                        TextField(text: $searchText){
                            Text("Поиск")
                                .foregroundStyle(.gray)
                        }
                        
                    }
                    .padding(11)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .frame(width: .infinity, height: 35)
                    .background {
                        RoundedRectangle(cornerRadius: 9)
                            .fill(colorScheme == .light ? Color(red: 0.933, green: 0.933, blue: 0.933) : Color("ServiceItemColor"))
                    }
                    .padding(.bottom, 12)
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
                                    .frame(width: .infinity, height: 10)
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
                    HStack{
                        QuickActionsButtonView(destinationView: TransferCatalogView() ,title: "Перевести по телефону", imageName: "arrowshape.turn.up.forward")
                        Spacer()
                        QuickActionsButtonView(destinationView: ContentUnavailableView("HUI", systemImage: "", description: Text("")),title: "Пополнить Black", imageName: "plus")
                        Spacer()
                        QuickActionsButtonView(destinationView: ContentUnavailableView("HUI", systemImage: "", description: Text("")),title: "Сканировать QR-код", imageName: "qrcode.viewfinder")
                        Spacer()
                        QuickActionsButtonView(destinationView: ContentUnavailableView("HUI", systemImage: "", description: Text("")),title: "Опланить айфоном", imageName: "wifi")
                    }
                    MoneyAccauntView(moneyAccaunts: nowProfile.moneyAccaunts)
                        .padding(.top, 8)
                    
                    
                    HStack{
                        VStack{
                            Button{
                                isPresentedSheetRealseCardView.toggle()
                            } label: {
                                VStack(alignment: .leading, spacing: 0){
                                    Text("Выпустить карту")
                                        .frame(maxWidth: 130)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                        .padding([.top, .horizontal], 10)
                                    Spacer()
                                    HStack{
                                        Spacer()
                                        Image(systemName: "creditcard.fill")
                                            .resizable()
                                            .frame(width: 40, height: 30, alignment: .bottom)
                                            .padding([.bottom, .trailing], 10)
                                        
                                    }
                                }
                            }
                            .frame(width: 180, height: 110)
                            .sheet(isPresented: $isPresentedSheetRealseCardView, content: {
                                ReleaseCardView(nowProfile: nowProfile)
                            })
                            .background{
                                RoundedRectangle(cornerRadius: cornerRadiusServiceItems)
                                    .fill(colorScheme == .light ? Color(red: 0.965, green: 0.969, blue: 0.976) : Color("ServiceItemColor"))
                            }
                            Button{
                                
                            } label: {
                                VStack(alignment: .leading, spacing: 0){
                                    Text("Инвестиции от 5 ₽")
                                        .frame(maxWidth: 130)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                        .padding([.top, .horizontal], 10)
                                    Spacer()
                                    HStack{
                                        Spacer()
                                        Image(systemName: "signpost.and.arrowtriangle.up")
                                            .resizable()
                                            .frame(width: 45, height: 50)
                                            .padding([.bottom, .trailing], 10)
                                        
                                    }
                                    
                                }
                                .frame(width: 180, height: 140, alignment: .top)
                            }
                            
                            .background{
                                RoundedRectangle(cornerRadius: cornerRadiusServiceItems)
                                    .fill(colorScheme == .light ? Color(red: 0.965, green: 0.969, blue: 0.976) : Color("ServiceItemColor"))
                            }
                        }
                        VStack{
                            Button{
                                isPresentedSheetRealseCapitalView.toggle()
                            } label: {
                                VStack(alignment: .leading, spacing: 0){
                                    Text("Копить")
                                        .frame(width: 80, height: 50)
                                        .padding([.vertical, .horizontal], 2)
                                    Spacer()
                                    HStack{
                                        Spacer()
                                        Image(systemName: "bitcoinsign.gauge.chart.leftthird.topthird.rightthird")
                                            .resizable()
                                            .frame(width: 50, height: 40)
                                            .padding([.bottom, .trailing], 10)
                                    }
                                }
                            }
                            .frame(width: 180, height: 140)
                            .sheet(isPresented: $isPresentedSheetRealseCapitalView, content: {
                                ReleaseCapitalView(nowProfile: nowProfile)
                            })
                            .background{
                                RoundedRectangle(cornerRadius: cornerRadiusServiceItems)
                                    .fill(colorScheme == .light ? Color(red: 0.965, green: 0.969, blue: 0.976) : Color("ServiceItemColor"))
                            }
                            Button {
                                
                            } label: {
                                VStack(alignment: .leading, spacing: 0){
                                    Text("Взять деньги")
                                        .frame(maxWidth: 130)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                        .padding([.top, .horizontal], 10)
                                    Spacer()
                                    HStack{
                                        Spacer()
                                        Image(systemName: "banknote.fill")
                                            .resizable()
                                            .frame(width: 40, height: 30, alignment: .bottom)
                                            .padding([.bottom, .trailing], 10)
                                        
                                    }
                                }
                                
                            }
                            .frame(width: 180, height: 110)
                            .background{
                                RoundedRectangle(cornerRadius: cornerRadiusServiceItems)
                                    .fill(colorScheme == .light ? Color(red: 0.965, green: 0.969, blue: 0.976) : Color("ServiceItemColor"))
                            }
                        }
                        
                    }
                    .bold()
                    .font(Font.custom("Neue Haas Unica W1G", size: 17))
                    .foregroundStyle(colorScheme == .light ? .black : .white)
                }
                .scrollClipDisabled()
            }
            .padding(.horizontal, 22)
            
        }
        
    }
}

#Preview {
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    MainView()
        .environment(nowProfile)
}
