//
//  GitHubRepository.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

protocol GitHubRepositoryProtocol {
    func searchUsers(query: String, page: Int) async throws -> SearchResponse
    func getUserDetails(username: String) async throws -> GitHubUser
    func getUserRepositories(username: String, page: Int) async throws -> [GitHubRepository]
}

final class GitHubRepositoryImpl: GitHubRepositoryProtocol {
    private let service: GitHubServiceProtocol
    
    init(service: GitHubServiceProtocol = GitHubService()) {
        self.service = service
    }
    
    func searchUsers(query: String, page: Int = 1) async throws -> SearchResponse {
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw NetworkError.invalidURL
        }
        
        return try await service.searchUsers(query: query, page: page)
    }
    
    func getUserDetails(username: String) async throws -> GitHubUser {
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw NetworkError.invalidURL
        }
        
        return try await service.getUserDetails(username: username)
    }
    
    func getUserRepositories(username: String, page: Int = 1) async throws -> [GitHubRepository] {
        guard !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw NetworkError.invalidURL
        }
        
        return try await service.getUserRepositories(username: username, page: page)
    }
}
