//
//  ErrorModel.swift
//  tincockGlack
//
//  Created by User on 17.09.2026.
//

import Foundation

struct ErrorModel: Identifiable {
    var name: String
    var error: String
    let id = UUID()
    
    init(name: String, error: String) {
        self.name = name
        self.error = error
    }
}
