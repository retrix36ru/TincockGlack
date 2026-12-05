//
//  TransferMenu.swift
//  TincockGlack
//
//  Created by User on 14.10.2026.
//

import SwiftUI

enum TypeTransfer{
    case byName
    case byCard
}

struct TransferMenu: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(Profile.self) var nowProfile
    @State private var currentPage = 0
    @State private var messageForTranseferring = ""
    @State private var ammountOfMonneys = ""
    @State private var ammountOfMonneysForCoverView = ""
    @State private var changeNick = false
    @State private var showError = false
    @State private var showEnterAmount = false
    @State private var isThereSameCurr = false
    @State private var errorModel = ErrorModel(name: "Error", error: "default error")
    @State var profileOfTranseferring: Profile
    @State var monAccByTrans : MoneyAccaunt
 
    var type: TypeTransfer
    
    init(nowMonneyAccauntOfByTranseferring: MoneyAccaunt,profileOfTranseferring: Profile, type: TypeTransfer) {
        _profileOfTranseferring = State(initialValue: profileOfTranseferring)
        _monAccByTrans = State(initialValue: nowMonneyAccauntOfByTranseferring)
        self.type = type
    }
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                ForEach(
                    Array(nowProfile.moneyAccaunts.enumerated()),
                    id: \.element
                ) { index, moneyAccauntOfOwner in
                    VStack(alignment: .leading) {
                        Text("c \(moneyAccauntOfOwner.name)")
                            .foregroundStyle(.gray)
                            .font(.system(size: 18))

                        Text("\(moneyAccauntOfOwner.cash) \(moneyAccauntOfOwner.currency.currencySymbol())")
                            .foregroundStyle(.white)
                            .font(.system(size: 28))
                            .bold()
                    }
                    .onAppear(perform: {
                        monAccByTrans = moneyAccauntOfOwner
                    })
                    .padding(.leading, 18)
                    .frame(maxWidth: .infinity, maxHeight: 98, alignment: .leading )
                    .background {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(
                                LinearGradient(
                                    colors: [Color("MADVWithCard"), .gray],
                                    startPoint: UnitPoint(x: -0.2, y: -0.5),
                                    endPoint: UnitPoint(x: 2.2, y: 0.5)
                                )
                            )
                    }
                    .padding(.horizontal, 22)
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(maxWidth: .infinity, maxHeight: 120)

            HStack(spacing: 8) {
                ForEach(0..<nowProfile.moneyAccaunts.count, id: \.self) { index in
                    Circle()
                        .fill(currentPage == index ? Color.blue : Color.gray)
                        .frame(
                            width: currentPage == index ? 10 : 6,
                            height: currentPage == index ? 10 : 6
                        )
                        .animation(.spring(), value: currentPage)
                }
            }
            //.padding(12)
            .clipShape(Capsule())
            .padding(.bottom, 20)

            Button {
                changeNick.toggle()
            } label: {
                Text(profileOfTranseferring.nickName)
                    .foregroundStyle(.gray)
                
            }
            .sheet(isPresented: $changeNick, content: {
                NavigationStack{
                    TransferCatalogSheetsView { anotherAcc in
                        self.profileOfTranseferring = anotherAcc
                        self.changeNick.toggle()
                    }
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Закрыть"){
                                changeNick.toggle()
                            }
                        }
                        
                        ToolbarItem(placement: .principal) {
                            Text("Кому перевести")
                                .font(.system(size: 18))
                                .bold()
                            
                        }
                    }
                }
            })
            .frame(maxWidth: .infinity, maxHeight: 52, alignment: .leading)
            .padding(.leading, 15)
            .background {
                RoundedRectangle(cornerRadius: 14)
                    .fill(
                        colorScheme == .light
                        ? Color(red: 0.969, green: 0.976, blue: 0.973)
                        : Color("ServiceItemColor")
                    )
            }
            .padding(.horizontal, 18)
            Button {
                showEnterAmount.toggle()
            } label: {
                Text(ammountOfMonneys == "" ? "Сумма от 0.1 \(monAccByTrans.currency.currencySymbol()) и до 1 000 000 \(monAccByTrans.currency.currencySymbol())" : "\(ammountOfMonneys)")
                    .foregroundStyle(ammountOfMonneys == "" ? .gray : .black)
            }
            .fullScreenCover(isPresented: $showEnterAmount, content: {
                NavigationStack{
                    EnterAmountView(ammountOfMonneys: $ammountOfMonneys, ammountOfMonneysForCoverView: $ammountOfMonneysForCoverView , currency: monAccByTrans.currency)
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar{
                            ToolbarItem(placement: .topBarLeading) {
                                Button("Закрыть"){
                                    ammountOfMonneysForCoverView = ""
                                    showEnterAmount.toggle()
                                }
                            }
                            
                            ToolbarItem(placement: .principal) {
                                VStack(spacing: 2){
                                    Text("\(monAccByTrans.name)")
                                        .font(.system(size: 12))
                                        .bold()
                                    Text("\(monAccByTrans.cash) \(monAccByTrans.currency.currencySymbol())")
                                }
                            }
                            
                            ToolbarItem(placement: .topBarTrailing){
                                Button("Сохранить"){
                                    ammountOfMonneys = ammountOfMonneysForCoverView
                                    showEnterAmount.toggle()
                                }
                            }
                        }
                }
            })
            .frame(maxWidth: .infinity, maxHeight: 58, alignment: .leading)
            .background{
                VStack{
                    Spacer()
                    Rectangle()
                        .frame(height: 0.5)
                        .foregroundStyle(.gray)
                }
            }
            .padding(.horizontal, 18)
            Button("Продолжить"){
                if (Decimal(string: ammountOfMonneys)! >= 0.1 && Decimal(string: ammountOfMonneys)! <= 1000000){
                    for moneyAccOfTransferring in profileOfTranseferring.moneyAccaunts {
                        if moneyAccOfTransferring.currency == monAccByTrans.currency {
                            MoneyAccaunt.transferMonneys(cash: Decimal(string: ammountOfMonneys)!, monneyAccauntSource: monAccByTrans, monneyAccauntDestination: moneyAccOfTransferring)
                            isThereSameCurr = true
                            break
                        }
                    }
                    if !isThereSameCurr{
                        let isThereMonAccAnymore = profileOfTranseferring.moneyAccaunts.count > 0
                        if isThereMonAccAnymore{
                            let firstMonAcc = profileOfTranseferring.moneyAccaunts[0]
                            MoneyAccaunt.transferMonneys(cash: Decimal(string: ammountOfMonneys)!, monneyAccauntSource: monAccByTrans, monneyAccauntDestination: firstMonAcc)
                        } else {
                            errorModel.name = "Перевод невозможен"
                            errorModel.error = "У данного пользователя нету никаких счетов"
                            showError.toggle()
                        }
                    }
                } else {
                    errorModel.name = "Неверная сумма"
                    errorModel.error = "Сумма не входит в нужный интервал"
                    showError.toggle()
                }
            }
            .foregroundStyle(.black)
            .alert(errorModel.name, isPresented: $showError, actions: {
                Button("Ok") {}
            })
            .frame(maxWidth: .infinity, maxHeight: 58)
            .background{
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color("LSBackgroundcolor"))
            }
            .padding(.horizontal, 18)
            Spacer()
        }
        .navigationTitle("Перевод по телефону")
    
    }
}

#Preview {
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    @Previewable @State var bindableProfile = Profile(nickName: "Чебоксар", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 4422 2222 5667", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    TransferMenu(nowMonneyAccauntOfByTranseferring: nowProfile.moneyAccaunts[0], profileOfTranseferring: bindableProfile, type: .byName)
        .environment(nowProfile)
}
