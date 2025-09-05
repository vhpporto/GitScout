//
//  UserRowView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct UserRowView: View {
    let user: GitHubUser
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImageView(
                url: URL(string: user.avatarURL),
                size: CGSize(width: 50, height: 50),
                cornerRadius: 25
            )
            .accessibilityLabel("Avatar for \(user.login)")
            
            VStack(alignment: .leading, spacing: 4) {
                Text(user.displayName)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(1)
                
                Text("@\(user.login)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                
                if let bio = user.bio, !bio.isEmpty {
                    Text(user.shortBio)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            
            Spacer()
            
            if let followers = user.followers {
                VStack(alignment: .trailing, spacing: 2) {
                    Text(user.followersText)
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                    
                    Text("followers")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                .accessibilityLabel("\(user.followersText) followers")
            }
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(user.displayName), username \(user.login)")
        .accessibilityHint("Double tap to view user details")
    }
}

#Preview {
    let sampleUser = GitHubUser(
        id: 1,
        login: "octocat",
        avatarURL: "https://avatars.githubusercontent.com/u/1?v=4",
        htmlURL: "https://github.com/octocat",
        name: "The Octocat",
        bio: "GitHub's mascot and Git software developer.",
        publicRepos: 8,
        followers: 4000,
        following: 9,
        company: "@github",
        location: "San Francisco",
        blog: "https://github.blog",
        email: nil,
        createdAt: "2007-10-20T05:24:19Z"
    )
    
    UserRowView(user: sampleUser)
        .padding()
}
