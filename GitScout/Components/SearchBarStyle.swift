//
//  SearchBarStyle.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct SearchBarStyle: ViewModifier {
    let isActive: Bool
    
    func body(content: Content) -> some View {
        content
            .background(Color.searchBackground)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isActive ? Color.primaryBlue : Color.searchBorder,
                        lineWidth: isActive ? 2 : 1
                    )
                    .animation(.easeInOut(duration: 0.2), value: isActive)
            )
            .cornerRadius(12)
            .shadow(
                color: isActive ? Color.primaryBlue.opacity(0.2) : Color.clear,
                radius: isActive ? 4 : 0,
                x: 0,
                y: 2
            )
            .animation(.easeInOut(duration: 0.2), value: isActive)
    }
}

extension View {
    func searchBarStyle(isActive: Bool = false) -> some View {
        self.modifier(SearchBarStyle(isActive: isActive))
    }
}
