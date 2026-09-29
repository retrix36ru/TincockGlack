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
}


