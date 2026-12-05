//
//  Profile.swift
//  tincockGlack
//
//  Created by User on 12.09.2026.
//

import SwiftData
import Foundation
import SwiftUI

enum Gender : Codable{
    case male
    case female
    case furry
    case none
}

@Model
class Profile {
    var nickName: String
    var password: String
    @Attribute(.externalStorage) var avatar: Data?
    var lastSign: String?
    var sex: Gender
    var moneyAccaunts: [MoneyAccaunt]
    var transactions: [Transaction]
    
    init(nickName: String, password: String, avatar: Data? = nil, lastSign: String? = nil, sex: Gender, moneyAccaunts: [MoneyAccaunt], transactions: [Transaction]) {
        self.nickName = nickName
        self.password = password
        self.avatar = avatar
        self.lastSign = lastSign
        self.sex = sex
        self.moneyAccaunts = moneyAccaunts
        self.transactions = transactions
    }
    @ViewBuilder
    func avatarImage(colorScheme: ColorScheme) -> some View {
        if let avatar = avatar, let image = UIImage(data: avatar)  {
            Image(uiImage: image)
                .resizable()
                .clipShape(Circle())
                .shadow(radius: 4)
                
            
        } else {
            Image(systemName: "person.fill")
                .resizable()
                .padding()
                .frame(width: 60,height: 60)
                .background(colorScheme == .light ? Color(red: 0.9, green: 0.9, blue: 0.9) : Color(red: 0.098, green: 0.098, blue: 0.098))
                .clipShape(Circle())
                .shadow(radius: 4)
        }
    }
    
    func orderAMoneyAccaunt(cash: Decimal, currency: Currency, card: Bool, name: String, goal: Decimal? = nil) {
        if card {
            let firstPart = "2222"
            let secondPart = Card.computedDetails(Int.random(in: 0...9999), .number)
            let thirdPart = Card.computedDetails(Int.random(in: 0...9999), .number)
            let fourPart = Card.computedDetails(Int.random(in: 0...9999), .number)
            let endDateM = Card.computedDetails((Int.random(in: 1...12)), .endDate)
            let endDateY = "\(Int.random(in: 26...36))"
            let cvc = Card.computedDetails(Int.random(in: 0...999), .cvc)
            let number = "\(firstPart) \(secondPart) \(thirdPart) \(fourPart)"
            let endDate = "\(endDateM)/\(endDateY)"
            self.moneyAccaunts.append(MoneyAccaunt.makeDebitAcc(cash: cash, currency: currency, card: Card(number: number, endDate: endDate, cvc: cvc) ,name: name))
            
        } else{
            self.moneyAccaunts.append(MoneyAccaunt.makeAccumAcc(cash: cash, currency: currency, name: name, goal: goal!))
        }
    }
    
    
    
    func destructorAMoneyAccaunt(destruct: MoneyAccaunt, index: Int) {
        moneyAccaunts.remove(at: index)
        let isThereMonAccAnymore = moneyAccaunts.count > 0
        if isThereMonAccAnymore{ //ДВА РАЗА ПОВТОРЯЕТСЯ ЕСЛИ ЕЩЕ РАЗ ПОХОЖЕЕ ТО Я СОСАЛ
            for otherMonAcc in moneyAccaunts {
                if otherMonAcc.currency == destruct.currency {
                    otherMonAcc.cash += destruct.cash
                    destruct.cash = 0
                    return
                }
            }
            let firstMonAcc = moneyAccaunts[0]
            switch firstMonAcc.currency {
            case .rub:
                firstMonAcc.cash += destruct.currency.toRub(cash: destruct.cash)
            case .eur:
                firstMonAcc.cash += destruct.currency.toEur(cash: destruct.cash)
            case .uah:
                firstMonAcc.cash += destruct.currency.toUah(cash: destruct.cash)
            case .usd:
                firstMonAcc.cash += destruct.currency.toUsd(cash: destruct.cash)
            }
            
        }
        
    }
}


