//
//  ContentView.swift
//  tincockGlack
//
//  Created by User on 10.09.2026.
//

import SwiftUI


struct LaunchScreenView: View {
    var body: some View {
        VStack(alignment: .center){
            Spacer()
            Image("LaunchScreenImage")
                .scaleEffect(1.5)
            Spacer()
            ProgressView()
                .scaleEffect(1.5)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color("LSBackgroundcolor"))
    }
}

#Preview {
    LaunchScreenView()
}
