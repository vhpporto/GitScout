//
//  GitScoutIcon.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct GitScoutIcon: View {
    let size: CGFloat
    let color: Color
    
    init(size: CGFloat = 24, color: Color = .primary) {
        self.size = size
        self.color = color
    }
    
    var body: some View {
        ZStack {
            // Background circle
            Circle()
                .fill(color.opacity(0.1))
                .frame(width: size, height: size)
            
            // Git branch icon combined with search
            Image(systemName: "git.branch.and.remote")
                .font(.system(size: size * 0.6, weight: .medium))
                .foregroundColor(color)
        }
    }
}

struct AppIcon: View {
    let size: CGFloat
    
    init(size: CGFloat = 60) {
        self.size = size
    }
    
    var body: some View {
        ZStack {
            // Black background with subtle gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.black, Color.black.opacity(0.9)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: size * 0.2))
            
            // "GS" Text - design mais próximo ao ícone gerado
            Text("GS")
                .font(.system(size: size * 0.45, weight: .black, design: .rounded))
                .foregroundColor(.white)
                .offset(y: -size * 0.05)
            
            // Subtle accent line
            Rectangle()
                .fill(Color.blue.opacity(0.6))
                .frame(width: size * 0.6, height: size * 0.02)
                .offset(y: size * 0.25)
        }
        .shadow(color: Color.black.opacity(0.3), radius: size * 0.08, x: 0, y: size * 0.04)
    }
}

#Preview {
    VStack(spacing: 20) {
        HStack(spacing: 20) {
            GitScoutIcon()
            GitScoutIcon(size: 32, color: .primaryBlue)
        }
        
        HStack(spacing: 20) {
            AppIcon(size: 60)
            AppIcon(size: 80)
            AppIcon(size: 120)
        }
        
        // Variação minimalista para ícone pequeno
        ZStack {
            Rectangle()
                .fill(Color.black)
                .frame(width: 40, height: 40)
                .cornerRadius(8)
            
            Text("GS")
                .font(.system(size: 16, weight: .black, design: .rounded))
                .foregroundColor(.white)
        }
    }
    .padding()
}
