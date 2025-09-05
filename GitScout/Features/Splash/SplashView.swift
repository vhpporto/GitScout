//
//  SplashView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct SplashView: View {
    @State private var isAnimating = false
    @State private var showMainContent = false
    
    var body: some View {
        if showMainContent {
            ContentView()
        } else {
            ZStack {
                // Modern gradient background (gray to black)
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.gray,
                        Color.black,
                        Color.gray
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    // Minimalist App Icon
                    ZStack {
                        // Simple circular background
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.1),
                                        Color.white.opacity(0.05)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 100, height: 100)
                            .overlay(
                                Circle()
                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                            )
                        
                        // Minimal git icon
                        Image(systemName: "git.branch")
                            .font(.system(size: 35, weight: .ultraLight))
                            .foregroundColor(.white)
                    }
                    .scaleEffect(isAnimating ? 1.0 : 0.8)
                    .opacity(isAnimating ? 1.0 : 0.0)
                    .animation(
                        .easeOut(duration: 1.2).delay(0.2),
                        value: isAnimating
                    )
                    
                    // App Name with modern typography
                    Text("GitScout")
                        .font(.system(size: 32, weight: .thin, design: .default))
                        .tracking(2)
                        .foregroundColor(.white)
                        .opacity(isAnimating ? 1.0 : 0.0)
                        .offset(y: isAnimating ? 0 : 30)
                        .animation(
                            .easeOut(duration: 1.0).delay(0.6),
                            value: isAnimating
                        )
                    
                    Spacer()
                    
                    // Minimal loading indicator
                    VStack(spacing: 20) {
                        Circle()
                            .stroke(Color.white.opacity(0.3), lineWidth: 2)
                            .frame(width: 20, height: 20)
                            .overlay(
                                Circle()
                                    .trim(from: 0, to: 0.3)
                                    .stroke(Color.white, lineWidth: 2)
                                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
                                    .animation(
                                        .linear(duration: 1.0).repeatForever(autoreverses: false),
                                        value: isAnimating
                                    )
                            )
                            .opacity(isAnimating ? 1.0 : 0.0)
                            .animation(
                                .easeOut(duration: 0.8).delay(1.0),
                                value: isAnimating
                            )
                    }
                    .padding(.bottom, 80)
                }
            }
            .onAppear {
                startAnimations()
            }
        }
    }
    
    private func startAnimations() {
        // Start the main animation
        withAnimation {
            isAnimating = true
        }
        
        // Navigate to main content after delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation(.easeInOut(duration: 0.8)) {
                showMainContent = true
            }
        }
    }
}

#Preview {
    SplashView()
}
