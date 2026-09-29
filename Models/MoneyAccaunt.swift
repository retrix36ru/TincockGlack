//
//  MoneyAccaunt.swift
//  TincockGlack
//
//  Created by User on 26.09.2026.
//

import Foundation
import SwiftData

enum Currency: String, Codable{
    case rub = "rub"
    case usd = "usd"
    case uah = "uah"
    case eur = "eur"
}

@Model
class MoneyAccaunt{
    var cash: Decimal
    var currency: Currency
    var card: Card?
    var name: String
    var id = UUID()
    
    init(cash: Decimal, currency: Currency, card: Card? = nil, name: String) {
        self.cash = cash
        self.currency = currency
        self.card = card
        self.name = name
    }
}
