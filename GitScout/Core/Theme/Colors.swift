//
//  Colors.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

extension Color {
    // Primary colors
    static let gitScoutPrimary = Color("GitScoutPrimary")
    static let gitScoutSecondary = Color("GitScoutSecondary")
    static let gitScoutAccent = Color("GitScoutAccent")
    
    // Background colors
    static let searchBarBackground = Color("SearchBarBackground")
    static let cardBackground = Color("CardBackground")
    
    // Custom colors with fallbacks
    static let primaryBlue = Color(red: 0.13, green: 0.59, blue: 0.95) // #2196F3
    static let lightGray = Color(red: 0.96, green: 0.96, blue: 0.96) // #F5F5F5
    static let darkGray = Color(red: 0.18, green: 0.18, blue: 0.18) // #2D2D2D
    
    // Search bar specific colors
    static let searchBackground: Color = {
        Color(UIColor.systemGray6)
    }()
    
    static let searchBorder: Color = {
        Color(UIColor.systemGray4)
    }()
}
