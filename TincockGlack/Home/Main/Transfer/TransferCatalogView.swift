//
//  TransferCatalogView.swift
//  TincockGlack
//
//  Created by User on 13.10.2026.
//

import SwiftUI
import SwiftData

struct TransferCatalogView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.isPresented) private var isPresented
    @Environment(Profile.self) private var nowProfile
    @State private var nameForTransfer = ""
    @Query private var accaunts: [Profile]
    var body: some View {
        VStack{
            TextField(text: $nameForTransfer) {
                Text("Имя")
            }
            .frame(maxWidth: .infinity, maxHeight: 52)
            .background{
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color(.releaseCard))
            }
            Spacer()
                .frame(height: 16)
            if !nowProfile.moneyAccaunts.isEmpty{
                ForEach(accaunts){ accaunt in
                    NavigationLink {
                        TransferMenu(nowMonneyAccauntOfByTranseferring: nowProfile.moneyAccaunts[0] ,profileOfTranseferring: accaunt, type: .byName)
                    } label: {
                        HStack{
                            accaunt.avatarImage(colorScheme: colorScheme)
                                .frame(width: 55,height: 55)
                            Spacer()
                                .frame(width: 16)
                            Text(accaunt.nickName == nowProfile.nickName ? "Себе" : accaunt.nickName)
                        }
                    }
                    .padding(.vertical, 8)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .foregroundStyle(Color(.standart))
            }
            Spacer()
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    let preview = PreviewModel()
    preview.addLotOfAcc()
    return TransferCatalogView()
        .environment(nowProfile)
        .modelContainer(preview.modelContainer)
    
}
