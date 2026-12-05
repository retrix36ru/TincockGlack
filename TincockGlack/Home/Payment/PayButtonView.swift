//
//  PayButtonView.swift
//  TincockGlack
//
//  Created by User on 07.11.2026.
//

import SwiftUI

struct PayButtonView: View {
    var imageName: String
    var text: String
    var body: some View {
        VStack{
            Image(systemName: imageName)
            Text(text)
        }
    }
}

//#Preview {
//    PayButtonView()
//}
