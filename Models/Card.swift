//
//  Card.swift
//  TincockGlack
//
//  Created by User on 26.09.2026.
//

import Foundation

enum PartOfCard{
    case number
    case endDate
    case cvc
}


struct Card: Codable{
    var number: String
    var endDate: String
    var cvc: String
    
    
    static func computedDetails(_ value: Int, _ type: PartOfCard) -> String {
        var diff: Int
        switch(type){
        case .number:
            diff = 4 - String(value).count
        case .endDate:
            diff = 2 - String(value).count
        case .cvc:
            diff = 3 - String(value).count
        }

        switch(diff){
        case 0:
            return "\(value)"
        case 1:
            return "0\(value)"
        case 2:
            return "00\(value)"
        case 3:
            return "000\(value)"
        default:
            return "0000"
        }
    }
    
}
