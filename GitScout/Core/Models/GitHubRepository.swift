//
//  GitHubRepository.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

struct GitHubRepository: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let fullName: String
    let description: String?
    let htmlURL: String
    let stargazersCount: Int
    let forksCount: Int
    let language: String?
    let isPrivate: Bool
    let createdAt: String
    let updatedAt: String
    let defaultBranch: String
    let size: Int
    let openIssuesCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id, name, description, language, size
        case fullName = "full_name"
        case htmlURL = "html_url"
        case stargazersCount = "stargazers_count"
        case forksCount = "forks_count"
        case isPrivate = "private"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case defaultBranch = "default_branch"
        case openIssuesCount = "open_issues_count"
    }
    
    // Computed properties for display
    var displayDescription: String {
        description ?? "No description available"
    }
    
    var starsText: String {
        formatNumber(stargazersCount)
    }
    
    var forksText: String {
        formatNumber(forksCount)
    }
    
    var languageText: String {
        language ?? "Unknown"
    }
    
    var sizeText: String {
        let sizeInMB = Double(size) / 1024.0
        if sizeInMB < 1 {
            return "\(size) KB"
        } else {
            return String(format: "%.1f MB", sizeInMB)
        }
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
