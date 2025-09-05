//
//  SearchViewModel.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation
import SwiftUI

@MainActor
final class SearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var users: [GitHubUser] = []
    @Published var loadingState: LoadingState = .idle
    @Published var hasMorePages = true
    
    private let repository: GitHubRepositoryProtocol
    private var currentPage = 1
    private var totalCount = 0
    private var searchTask: Task<Void, Never>?
    
    init(repository: GitHubRepositoryProtocol = GitHubRepositoryImpl()) {
        self.repository = repository
    }
    
    deinit {
        searchTask?.cancel()
    }
    
    func searchUsers() {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            clearResults()
            return
        }
        
        searchTask?.cancel()
        
        searchTask = Task {
            await performSearch(isNewSearch: true)
        }
    }
    
    func loadMoreUsers() {
        guard hasMorePages && !loadingState.isLoading else { return }
        
        searchTask?.cancel()
        
        searchTask = Task {
            await performSearch(isNewSearch: false)
        }
    }
    
    func refresh() async {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        
        await performSearch(isNewSearch: true)
    }
    
    private func performSearch(isNewSearch: Bool) async {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else {
            clearResults()
            return
        }
        
        if isNewSearch {
            currentPage = 1
            loadingState = .loading
        }
        
        do {
            let response = try await repository.searchUsers(query: query, page: currentPage)
            
            if Task.isCancelled { return }
            
            if isNewSearch {
                users = response.items
                totalCount = response.totalCount
            } else {
                users.append(contentsOf: response.items)
            }
            
            currentPage += 1
            hasMorePages = users.count < totalCount && response.items.count == 30
            
            loadingState = users.isEmpty ? .loaded : .loaded
            
        } catch {
            if Task.isCancelled { return }
            
            let networkError = error as? NetworkError ?? .unknown
            loadingState = .error(networkError)
            
            if isNewSearch {
                users = []
                hasMorePages = false
            }
        }
    }
    
    private func clearResults() {
        searchTask?.cancel()
        users = []
        loadingState = .idle
        hasMorePages = true
        currentPage = 1
        totalCount = 0
    }
    
    var shouldShowEmptyState: Bool {
        users.isEmpty && loadingState == .loaded
    }
    
    var shouldShowContent: Bool {
        !users.isEmpty
    }
    
    var shouldShowError: Bool {
        if case .error = loadingState {
            return true
        }
        return false
    }
    
    var shouldShowLoading: Bool {
        loadingState.isLoading && users.isEmpty
    }
}
