//
//  StateManager.swift
//  tincockGlack
//
//  Created by User on 17.09.2026.
//

import Foundation
import Observation

enum ScreenState{
    case login
    case load
    case registration
    case home
}

@Observable
class ScreenManager{
    var screenState: ScreenState
    init(screenState: ScreenState = .load) {
        self.screenState = screenState
    }
}
