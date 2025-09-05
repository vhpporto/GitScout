//
//  SearchView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("GitScout")
                .navigationBarTitleDisplayMode(.large)
                .searchable(
                    text: $viewModel.searchText,
                    placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Search GitHub users..."
                )
                .onSubmit(of: .search) {
                    viewModel.searchUsers()
                }
                .onChange(of: viewModel.searchText) { _ in
                    if viewModel.searchText.isEmpty {
                        viewModel.searchUsers()
                    }
                }
                .refreshable {
                    await viewModel.refresh()
                }
        }
    }
    
    @ViewBuilder
    private var content: some View {
        if viewModel.shouldShowLoading {
            LoadingView(message: "Searching users...")
        } else if viewModel.shouldShowError {
            ErrorView(error: viewModel.loadingState.error!) {
                viewModel.searchUsers()
            }
        } else if viewModel.shouldShowEmptyState {
            EmptyStateView(
                title: "No Users Found",
                message: "Try searching for a different username or check your spelling",
                systemImage: "person.crop.circle.badge.questionmark"
            )
        } else if viewModel.shouldShowContent {
            usersList
        } else {
            EmptyStateView(
                title: "Discover GitHub Users",
                message: "Search for GitHub users by their username and explore their repositories",
                systemImage: "magnifyingglass.circle"
            )
        }
    }
    
    private var usersList: some View {
        List {
            ForEach(viewModel.users) { user in
                NavigationLink(destination: UserDetailView(username: user.login)) {
                    UserRowView(user: user)
                }
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                .onAppear {
                    if user.id == viewModel.users.last?.id {
                        viewModel.loadMoreUsers()
                    }
                }
            }
            
            if viewModel.hasMorePages && !viewModel.users.isEmpty {
                HStack {
                    Spacer()
                    ProgressView()
                        .padding()
                    Spacer()
                }
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(PlainListStyle())
    }
}

#Preview {
    SearchView()
}
