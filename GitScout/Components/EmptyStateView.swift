//
//  EmptyStateView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct EmptyStateView: View {
    let title: String
    let message: String
    let systemImage: String
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: systemImage)
                .font(.system(size: 60))
                .foregroundColor(.secondary)
                .accessibilityLabel("\(systemImage) icon")
            
            VStack(spacing: 8) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                
                Text(message)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title): \(message)")
    }
}

#Preview {
    EmptyStateView(
        title: "No Users Found",
        message: "Try searching for a different username or check your spelling",
        systemImage: "person.crop.circle.badge.questionmark"
    )
}

#Preview("Discover Users") {
    EmptyStateView(
        title: "Discover GitHub Users",
        message: "Search for GitHub users by their username and explore their repositories",
        systemImage: "magnifyingglass.circle"
    )
}

#Preview("No Repositories") {
    EmptyStateView(
        title: "No Public Repositories",
        message: "This user doesn't have any public repositories yet",
        systemImage: "folder"
    )
}
