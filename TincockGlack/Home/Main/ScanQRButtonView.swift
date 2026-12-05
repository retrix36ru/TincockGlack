//
//  ScanQRButtonView.swift
//  TincockGlack
//
//  Created by User on 02.11.2026.
//

import SwiftUI

struct ScanQRButtonView: View {
    var body: some View {
        QuickActionsButtonView(title: "Сканировать QR-код", imageName: "qrcode.viewfinder")
    }
}

#Preview {
    ScanQRButtonView()
}
