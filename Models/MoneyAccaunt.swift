//
//  MoneyAccaunt.swift
//  TincockGlack
//
//  Created by User on 26.09.2026.
//

import Foundation
import SwiftData

enum Currency: String, Codable , Identifiable, CaseIterable{
    case rub = "Рубли"
    case usd = "Доллары"
    case uah = "Гривны"
    case eur = "Евро"
    
    var id: Self { self }
    
    func currencySymbol() -> String {
        switch self {
        case .rub: return "₽"
        case .usd: return "$"
        case .uah: return "₴"
        case .eur: return "€"
        }
    }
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
