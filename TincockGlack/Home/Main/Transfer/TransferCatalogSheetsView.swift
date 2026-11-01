//
//  TransferCatalogItemSheetsView.swift
//  TincockGlack
//
//  Created by User on 26.10.2026.
//

import SwiftUI
import SwiftData

struct TransferCatalogSheetsView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(Profile.self) private var nowProfile
    @Query private var accaunts: [Profile]
    @State private var nameForTransfer = ""
    var select: (Profile) -> Void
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
            ForEach(accaunts){ accaunt in
                Button {
                    select(accaunt)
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
            .navigationTitle("Кому перевести?")
            .foregroundStyle(Color(.standart))
            Spacer()
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    @Previewable @State var nowProfile = Profile(nickName: "ОлегПро", password: "12345", avatar: UIImage(resource: .avatarForSD).pngData()!, sex: .male, moneyAccaunts: [MoneyAccaunt.makeDebitAcc(cash: 100, currency: .rub, card: Card(number: "2222 2222 2222 2222", endDate: "10/45", cvc: "323") ,name: "Black"),MoneyAccaunt.makeAccumAcc(cash: 340, currency: .rub, name: "Kopim", goal: 1000)], transactions: [])
    let preview = PreviewModel()
    preview.addPrevAcc()
    preview.addLotOfAcc()
    return TransferCatalogSheetsView(select: { _ in
        print("Hello")
    })
        .environment(nowProfile)
        .modelContainer(preview.modelContainer)
}
