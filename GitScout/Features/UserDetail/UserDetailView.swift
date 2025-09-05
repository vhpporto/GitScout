//
//  UserDetailView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct UserDetailView: View {
    let username: String
    @StateObject private var viewModel: UserDetailViewModel
    
    init(username: String) {
        self.username = username
        self._viewModel = StateObject(wrappedValue: UserDetailViewModel(username: username))
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                userHeader
                
                repositoriesSection
            }
        }
        .navigationTitle(username)
        .navigationBarTitleDisplayMode(.inline)
        .refreshable {
            await viewModel.refresh()
        }
        .onAppear {
            viewModel.loadUser()
            viewModel.loadRepositories()
        }
    }
    
    @ViewBuilder
    private var userHeader: some View {
        if viewModel.shouldShowUserLoading {
            LoadingView(message: "Loading user...")
                .frame(height: 200)
        } else if viewModel.shouldShowUserError {
            ErrorView(error: viewModel.userLoadingState.error!) {
                viewModel.loadUser()
            }
            .frame(height: 200)
        } else if let user = viewModel.user {
            UserHeaderView(user: user)
        }
    }
    
    @ViewBuilder
    private var repositoriesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Repositories")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()
                
                if let user = viewModel.user {
                    Text("\(user.publicRepos ?? 0)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding(.horizontal)
            
            repositoriesContent
        }
        .padding(.top, 20)
    }
    
    @ViewBuilder
    private var repositoriesContent: some View {
        if viewModel.shouldShowReposLoading {
            LoadingView(message: "Loading repositories...")
                .frame(height: 200)
        } else if viewModel.shouldShowReposError {
            ErrorView(error: viewModel.reposLoadingState.error!) {
                viewModel.loadRepositories()
            }
            .padding(.horizontal)
        } else if viewModel.shouldShowEmptyRepos {
            EmptyStateView(
                title: "No Public Repositories",
                message: "This user doesn't have any public repositories yet",
                systemImage: "folder"
            )
            .padding(.horizontal)
        } else {
            repositoriesList
        }
    }
    
    private var repositoriesList: some View {
        LazyVStack(spacing: 12) {
            ForEach(viewModel.repositories) { repo in
                Button {
                    openRepository(repo)
                } label: {
                    RepositoryRowView(repository: repo)
                        .padding(.horizontal)
                }
                .buttonStyle(PlainButtonStyle())
                .onAppear {
                    if repo.id == viewModel.repositories.last?.id {
                        viewModel.loadMoreRepositories()
                    }
                }
                
                if repo.id != viewModel.repositories.last?.id {
                    Divider()
                        .padding(.horizontal)
                }
            }
            
            if viewModel.hasMoreRepos && !viewModel.repositories.isEmpty {
                HStack {
                    Spacer()
                    ProgressView()
                        .padding()
                    Spacer()
                }
            }
        }
    }
    
    private func openRepository(_ repository: GitHubRepository) {
        guard let url = URL(string: repository.htmlURL) else { return }
        UIApplication.shared.open(url)
    }
}

struct UserHeaderView: View {
    let user: GitHubUser
    
    var body: some View {
        VStack(spacing: 16) {
            AsyncImageView(
                url: URL(string: user.avatarURL),
                size: CGSize(width: 120, height: 120),
                cornerRadius: 60
            )
            .accessibilityLabel("Profile picture for \(user.displayName)")
            
            VStack(spacing: 8) {
                Text(user.displayName)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                Text("@\(user.login)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                if let bio = user.bio, !bio.isEmpty {
                    Text(bio)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
            
            userInfoRow
            
            if let company = user.company, !company.isEmpty {
                HStack {
                    Image(systemName: "building.2")
                        .foregroundColor(.secondary)
                    Text(company)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .accessibilityLabel("Works at \(company)")
            }
            
            if let location = user.location, !location.isEmpty {
                HStack {
                    Image(systemName: "location")
                        .foregroundColor(.secondary)
                    Text(location)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .accessibilityLabel("Located in \(location)")
            }
            
            if let blog = user.blog, !blog.isEmpty, blog != "null" {
                Button {
                    openURL(blog)
                } label: {
                    HStack {
                        Image(systemName: "link")
                        Text(blog)
                            .lineLimit(1)
                    }
                    .font(.body)
                    .foregroundColor(.blue)
                }
                .accessibilityLabel("Website: \(blog)")
            }
        }
        .padding()
    }
    
    private var userInfoRow: some View {
        HStack(spacing: 24) {
            VStack {
                Text(user.followersText)
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("followers")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .accessibilityLabel("\(user.followersText) followers")
            
            VStack {
                Text(user.followingText)
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("following")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .accessibilityLabel("\(user.followingText) following")
            
            VStack {
                Text("\(user.publicRepos ?? 0)")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("repos")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .accessibilityLabel("\(user.publicRepos ?? 0) repositories")
        }
    }
    
    private func openURL(_ urlString: String) {
        var urlToOpen = urlString
        if !urlToOpen.hasPrefix("http://") && !urlToOpen.hasPrefix("https://") {
            urlToOpen = "https://" + urlToOpen
        }
        
        guard let url = URL(string: urlToOpen) else { return }
        UIApplication.shared.open(url)
    }
}

#Preview {
    NavigationStack {
        UserDetailView(username: "octocat")
    }
}
