//
//  EnterAmountView.swift
//  TincockGlack
//
//  Created by User on 30.10.2026.
//

import SwiftUI

struct EnterAmountView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var ammountOfMonneys: String
    @Binding var ammountOfMonneysForCoverView: String
    var currency : Currency
    var body: some View {
        VStack{
            TextField(text: $ammountOfMonneysForCoverView){
                Text(currency.currencySymbol())
            }
            .multilineTextAlignment(.center)
            .keyboardType(.decimalPad)
            .frame(maxWidth: .infinity, maxHeight: 28)
            .frame(maxWidth: .infinity, maxHeight: 48)
            .background{
                Rectangle()
                    .fill(Color("CardViewColor"))
            }
            Spacer()
            Button{
                ammountOfMonneys = ammountOfMonneysForCoverView
                dismiss()
            } label: {
                Text("Готово")
                    .font(Font.custom("Neue Haas Unica W1G", size: 16))
            }
            .frame(width: 90, height: 50)
    
            .foregroundStyle(.white)
            .background{
                RoundedRectangle(cornerRadius: 4)
                    .fill(.blue)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.bottom, 15)
        }
        
    }
}

#Preview {
    @Previewable @State var ammountMonneys = ""
    @Previewable @State var ammountOfMonneysForCoverView = ""
    EnterAmountView(ammountOfMonneys: $ammountMonneys, ammountOfMonneysForCoverView: $ammountOfMonneysForCoverView ,currency: .rub)
}
