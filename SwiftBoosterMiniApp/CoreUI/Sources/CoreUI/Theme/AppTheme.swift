//
//  AppTheme.swift
//  CoreUI
//
//  Created by BADR  QABA on 2026-06-27.
//

import SwiftBoosterUI
import SwiftUI

public struct AppTheme: ThemeProviding {
    
    public init() {}
    
    public func color(_ name: String) -> Color {
        Color(name, bundle: .coreUIBundle)
    }
}
