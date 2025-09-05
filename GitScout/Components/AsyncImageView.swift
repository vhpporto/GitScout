//
//  AsyncImageView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct AsyncImageView: View {
    let url: URL?
    let size: CGSize
    let cornerRadius: CGFloat
    
    init(url: URL?, size: CGSize, cornerRadius: CGFloat = 0) {
        self.url = url
        self.size = size
        self.cornerRadius = cornerRadius
    }
    
    var body: some View {
        AsyncImage(url: url) { image in
            image
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: size.width, height: size.height)
                .clipped()
                .cornerRadius(cornerRadius)
                .accessibilityLabel("Profile image")
        } placeholder: {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(Color.gray.opacity(0.3))
                .frame(width: size.width, height: size.height)
                .overlay(
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: min(size.width, size.height) * 0.6))
                        .foregroundColor(.gray)
                        .accessibilityLabel("Default profile image")
                )
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        AsyncImageView(
            url: URL(string: "https://avatars.githubusercontent.com/u/1?v=4"),
            size: CGSize(width: 50, height: 50),
            cornerRadius: 25
        )
        
        AsyncImageView(
            url: URL(string: "https://avatars.githubusercontent.com/u/1?v=4"),
            size: CGSize(width: 120, height: 120),
            cornerRadius: 60
        )
        
        // Test with nil URL to show placeholder
        AsyncImageView(
            url: nil,
            size: CGSize(width: 80, height: 80),
            cornerRadius: 40
        )
    }
    .padding()
}
