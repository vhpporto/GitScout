//
//  GitHubUser.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

struct GitHubUser: Codable, Identifiable, Equatable {
    let id: Int
    let login: String
    let avatarURL: String
    let htmlURL: String
    let name: String?
    let bio: String?
    let publicRepos: Int?
    let followers: Int?
    let following: Int?
    let company: String?
    let location: String?
    let blog: String?
    let email: String?
    let createdAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id, login, name, bio, company, location, blog, email
        case avatarURL = "avatar_url"
        case htmlURL = "html_url"
        case publicRepos = "public_repos"
        case followers, following
        case createdAt = "created_at"
    }
    
    // Computed properties for display
    var displayName: String {
        name ?? login
    }
    
    var shortBio: String {
        guard let bio = bio, !bio.isEmpty else { return "" }
        return bio.count > 100 ? String(bio.prefix(97)) + "..." : bio
    }
    
    var followersText: String {
        guard let followers = followers else { return "0" }
        return formatNumber(followers)
    }
    
    var followingText: String {
        guard let following = following else { return "0" }
        return formatNumber(following)
    }
    
    var reposText: String {
        guard let publicRepos = publicRepos else { return "0" }
        return formatNumber(publicRepos)
    }
    
    private func formatNumber(_ number: Int) -> String {
        if number >= 1000000 {
            return String(format: "%.1fM", Double(number) / 1000000)
        } else if number >= 1000 {
            return String(format: "%.1fK", Double(number) / 1000)
        } else {
            return "\(number)"
        }
    }
}
