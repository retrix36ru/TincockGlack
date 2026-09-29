//
//  Transaction.swift
//  TincockGlack
//
//  Created by User on 26.09.2026.
//

import Foundation
import SwiftData

enum TypeTransaction: String, Codable{
    case pay = "pay"
    case get = "get"
}

@Model
class Transaction{
    var typeTransaction: TypeTransaction
    var amount: Decimal
    var source: MoneyAccaunt
    var destination: MoneyAccaunt
    
    init(typeTransaction: TypeTransaction, amount: Decimal, source: MoneyAccaunt, destination: MoneyAccaunt) {
        self.typeTransaction = typeTransaction
        self.amount = amount
        self.source = source
        self.destination = destination
    }
}
