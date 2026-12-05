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
    
    func toRub(cash: Decimal) -> Decimal {
        switch self {
        case .rub: return cash
        case .usd: return cash * 80.55
        case .uah: return cash * 1.76
        case .eur: return cash * 89.81
        }
    }
    
    func toUsd(cash: Decimal) -> Decimal {
        switch self {
        case .rub: return cash
        case .usd: return cash * 80.55
        case .uah: return cash * 1.76
        case .eur: return cash * 89.81
        }
    }
    
    func toUah(cash: Decimal) -> Decimal {
        switch self {
        case .rub: return cash
        case .usd: return cash * 80.55
        case .uah: return cash * 1.76
        case .eur: return cash * 89.81
        }
    }
    
    func toEur(cash: Decimal) -> Decimal {
        switch self {
        case .rub: return cash
        case .usd: return cash * 80.55
        case .uah: return cash * 1.76
        case .eur: return cash * 89.81
        }
    }
}

@Model
class MoneyAccaunt{
    var cash: Decimal
    var goal: Decimal?
    var currency: Currency
    var card: Card?
    var name: String
    var id = UUID()
    
    private init(cash: Decimal, currency: Currency, card: Card? = nil, name: String, goal: Decimal? = nil) {
        self.cash = cash
        self.currency = currency
        self.card = card
        self.name = name
        self.goal = goal
    }
    
    deinit {
        print("Счёт закрыт")
    }
    
    public static func makeDebitAcc(cash: Decimal, currency: Currency, card: Card, name: String) -> MoneyAccaunt {
        return MoneyAccaunt(cash: cash, currency: currency,card: card ,name: name)
    }
    public static func makeAccumAcc(cash: Decimal, currency: Currency, name: String, goal: Decimal) -> MoneyAccaunt {
        return MoneyAccaunt(cash: cash, currency: currency,name: name, goal: goal)
    }
    
    public static func transferMonneys(cash: Decimal, monneyAccauntSource: MoneyAccaunt, monneyAccauntDestination: MoneyAccaunt) {
        monneyAccauntSource.cash -= cash
        if monneyAccauntSource.currency == monneyAccauntDestination.currency{
            monneyAccauntDestination.cash += cash
        } else{
            switch monneyAccauntDestination.currency{
            case .rub:
                monneyAccauntDestination.cash += monneyAccauntSource.currency.toRub(cash: cash)
            case .usd:
                monneyAccauntDestination.cash += monneyAccauntSource.currency.toUsd(cash: cash)
            case .uah:
                monneyAccauntDestination.cash += monneyAccauntSource.currency.toUah(cash: cash)
            case .eur:
                monneyAccauntDestination.cash += monneyAccauntSource.currency.toEur(cash: cash)
            }
        }
    }
}
