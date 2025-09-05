//
//  UserDetailViewModel.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation
import SwiftUI

@MainActor
final class UserDetailViewModel: ObservableObject {
    @Published var user: GitHubUser?
    @Published var repositories: [GitHubRepository] = []
    @Published var userLoadingState: LoadingState = .idle
    @Published var reposLoadingState: LoadingState = .idle
    @Published var hasMoreRepos = true
    
    private let repository: GitHubRepositoryProtocol
    private let username: String
    private var currentRepoPage = 1
    private var loadUserTask: Task<Void, Never>?
    private var loadReposTask: Task<Void, Never>?
    
    init(username: String, repository: GitHubRepositoryProtocol = GitHubRepositoryImpl()) {
        self.username = username
        self.repository = repository
    }
    
    deinit {
        loadUserTask?.cancel()
        loadReposTask?.cancel()
    }
    
    func loadUser() {
        loadUserTask?.cancel()
        
        loadUserTask = Task {
            userLoadingState = .loading
            
            do {
                let userDetails = try await repository.getUserDetails(username: username)
                
                if Task.isCancelled { return }
                
                user = userDetails
                userLoadingState = .loaded
                
            } catch {
                if Task.isCancelled { return }
                
                let networkError = error as? NetworkError ?? .unknown
                userLoadingState = .error(networkError)
            }
        }
    }
    
    func loadRepositories() {
        loadReposTask?.cancel()
        
        loadReposTask = Task {
            await performLoadRepositories(isNewLoad: true)
        }
    }
    
    func loadMoreRepositories() {
        guard hasMoreRepos && !reposLoadingState.isLoading else { return }
        
        loadReposTask?.cancel()
        
        loadReposTask = Task {
            await performLoadRepositories(isNewLoad: false)
        }
    }
    
    func refresh() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask {
                await self.refreshUser()
            }
            
            group.addTask {
                await self.refreshRepositories()
            }
        }
    }
    
    private func refreshUser() async {
        do {
            let userDetails = try await repository.getUserDetails(username: username)
            user = userDetails
            userLoadingState = .loaded
        } catch {
            let networkError = error as? NetworkError ?? .unknown
            userLoadingState = .error(networkError)
        }
    }
    
    private func refreshRepositories() async {
        await performLoadRepositories(isNewLoad: true)
    }
    
    private func performLoadRepositories(isNewLoad: Bool) async {
        if isNewLoad {
            currentRepoPage = 1
            reposLoadingState = .loading
        }
        
        do {
            let repos = try await repository.getUserRepositories(
                username: username,
                page: currentRepoPage
            )
            
            if Task.isCancelled { return }
            
            if isNewLoad {
                repositories = repos
            } else {
                repositories.append(contentsOf: repos)
            }
            
            currentRepoPage += 1
            hasMoreRepos = repos.count == 30
            reposLoadingState = .loaded
            
        } catch {
            if Task.isCancelled { return }
            
            let networkError = error as? NetworkError ?? .unknown
            reposLoadingState = .error(networkError)
            
            if isNewLoad {
                repositories = []
                hasMoreRepos = false
            }
        }
    }
    
    var shouldShowUserLoading: Bool {
        userLoadingState.isLoading
    }
    
    var shouldShowUserError: Bool {
        if case .error = userLoadingState {
            return true
        }
        return false
    }
    
    var shouldShowReposLoading: Bool {
        reposLoadingState.isLoading && repositories.isEmpty
    }
    
    var shouldShowReposError: Bool {
        if case .error = reposLoadingState {
            return repositories.isEmpty
        }
        return false
    }
    
    var shouldShowEmptyRepos: Bool {
        repositories.isEmpty && reposLoadingState == .loaded
    }
}
