//
//  quickActionsButtonView.swift
//  TincockGlack
//
//  Created by User on 25.09.2026.
//

import SwiftUI

struct QuickActionsButtonView<Content: View>: View {
    @Environment(\.colorScheme) var colorScheme
    var destinationView: Content
    var title: String
    var imageName: String
    var body: some View {
        NavigationLink{
            destinationView
        } label: {
            VStack{
                Image(systemName: imageName)
                    .frame(width: 80, height: 50)
                    .background {
                        RoundedRectangle(cornerRadius: 14)
                            .fill(colorScheme == .light ? Color(red: 0.969, green: 0.976, blue: 0.973):  Color("ServiceItemColor"))
                    }
                Text(title)
                    .foregroundStyle(colorScheme == .light ? .black : .white)
                    .frame(width: 80)
                    .font(Font.custom("Neue Haas Unica W1G", size: 12))
            }
        }
    }
}

#Preview {
    QuickActionsButtonView(destinationView: ContentUnavailableView("HUI", systemImage: "", description: Text("")),title: "Перевести по телефону", imageName: "microphone")
}
