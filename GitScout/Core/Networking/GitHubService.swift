//
//  GitHubService.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

protocol GitHubServiceProtocol {
    func searchUsers(query: String, page: Int) async throws -> SearchResponse
    func getUserDetails(username: String) async throws -> GitHubUser
    func getUserRepositories(username: String, page: Int) async throws -> [GitHubRepository]
}

final class GitHubService: GitHubServiceProtocol {
    private let networkManager: NetworkManagerProtocol
    private let itemsPerPage = 30
    
    init(networkManager: NetworkManagerProtocol = NetworkManager.shared) {
        self.networkManager = networkManager
    }
    
    func searchUsers(query: String, page: Int = 1) async throws -> SearchResponse {
        let endpoint = GitHubEndpoint.searchUsers(
            query: query,
            page: page,
            perPage: itemsPerPage
        )
        
        return try await networkManager.request(endpoint)
    }
    
    func getUserDetails(username: String) async throws -> GitHubUser {
        let endpoint = GitHubEndpoint.userDetail(username: username)
        return try await networkManager.request(endpoint)
    }
    
    func getUserRepositories(username: String, page: Int = 1) async throws -> [GitHubRepository] {
        let endpoint = GitHubEndpoint.userRepositories(
            username: username,
            page: page,
            perPage: itemsPerPage
        )
        
        return try await networkManager.request(endpoint)
    }
}
