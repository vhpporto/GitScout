//
//  GitHubEndpoint.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

enum HTTPMethod: String {
    case GET = "GET"
    case POST = "POST"
    case PUT = "PUT"
    case DELETE = "DELETE"
}

enum GitHubEndpoint {
    case searchUsers(query: String, page: Int, perPage: Int)
    case userDetail(username: String)
    case userRepositories(username: String, page: Int, perPage: Int)
    
    var path: String {
        switch self {
        case .searchUsers:
            return "/search/users"
        case .userDetail(let username):
            return "/users/\(username)"
        case .userRepositories(let username, _, _):
            return "/users/\(username)/repos"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .searchUsers, .userDetail, .userRepositories:
            return .GET
        }
    }
    
    var queryItems: [URLQueryItem] {
        switch self {
        case .searchUsers(let query, let page, let perPage):
            return [
                URLQueryItem(name: "q", value: query),
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "per_page", value: "\(perPage)"),
                URLQueryItem(name: "sort", value: "followers"),
                URLQueryItem(name: "order", value: "desc")
            ]
        case .userDetail:
            return []
        case .userRepositories(_, let page, let perPage):
            return [
                URLQueryItem(name: "page", value: "\(page)"),
                URLQueryItem(name: "per_page", value: "\(perPage)"),
                URLQueryItem(name: "sort", value: "updated"),
                URLQueryItem(name: "direction", value: "desc"),
                URLQueryItem(name: "type", value: "public")
            ]
        }
    }
    
    var headers: [String: String] {
        return [:]
    }
}
