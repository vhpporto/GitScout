//
//  RepositoryRowView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct RepositoryRowView: View {
    let repository: GitHubRepository
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(repository.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(1)
                
                Spacer()
                
                if !repository.isPrivate {
                    Image(systemName: "globe")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .accessibilityLabel("Public repository")
                } else {
                    Image(systemName: "lock")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .accessibilityLabel("Private repository")
                }
            }
            
            if !repository.displayDescription.isEmpty {
                Text(repository.displayDescription)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
            }
            
            HStack(spacing: 16) {
                if let language = repository.language {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(colorForLanguage(language))
                            .frame(width: 8, height: 8)
                        
                        Text(language)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .accessibilityLabel("Written in \(language)")
                }
                
                HStack(spacing: 4) {
                    Image(systemName: "star")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Text(repository.starsText)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .accessibilityLabel("\(repository.starsText) stars")
                
                if repository.forksCount > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: "tuningfork")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text(repository.forksText)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .accessibilityLabel("\(repository.forksText) forks")
                }
                
                Spacer()
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(repository.name) repository")
        .accessibilityHint("Double tap to open in browser")
    }
    
    private func colorForLanguage(_ language: String) -> Color {
        switch language.lowercased() {
        case "swift":
            return .orange
        case "javascript", "typescript":
            return .yellow
        case "python":
            return .blue
        case "java":
            return .red
        case "kotlin":
            return .purple
        case "go":
            return .cyan
        case "rust":
            return .brown
        case "c++", "c":
            return .gray
        default:
            return .secondary
        }
    }
}

#Preview {
    let sampleRepo = GitHubRepository(
        id: 1,
        name: "Hello-World",
        fullName: "octocat/Hello-World",
        description: "This your first repo!",
        htmlURL: "https://github.com/octocat/Hello-World",
        stargazersCount: 1500,
        forksCount: 500,
        language: "Swift",
        isPrivate: false,
        createdAt: "2011-01-26T19:01:12Z",
        updatedAt: "2011-01-26T19:14:43Z",
        defaultBranch: "main",
        size: 108,
        openIssuesCount: 2
    )
    
    RepositoryRowView(repository: sampleRepo)
        .padding()
}
