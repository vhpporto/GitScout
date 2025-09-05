//
//  NetworkManager.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

protocol NetworkManagerProtocol {
    func request<T: Codable>(_ endpoint: GitHubEndpoint) async throws -> T
}

final class NetworkManager: NetworkManagerProtocol {
    static let shared = NetworkManager()
    
    private let session: URLSession
    private let baseURL = "https://api.github.com"
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func request<T: Codable>(_ endpoint: GitHubEndpoint) async throws -> T {
        guard let url = buildURL(for: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        let request = buildRequest(url: url, endpoint: endpoint)
        
        do {
            let (data, response) = try await session.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.unknown
            }
            
            // Handle different HTTP status codes
            switch httpResponse.statusCode {
            case 200...299:
                break
            case 401:
                throw NetworkError.unauthorized
            case 403:
                // Check if it's rate limit exceeded
                if let remainingHeader = httpResponse.value(forHTTPHeaderField: "X-RateLimit-Remaining"),
                   remainingHeader == "0" {
                    throw NetworkError.rateLimitExceeded
                } else {
                    throw NetworkError.unauthorized
                }
            case 404:
                throw NetworkError.notFound
            case 500...599:
                throw NetworkError.serverError(httpResponse.statusCode)
            default:
                throw NetworkError.networkError("HTTP \(httpResponse.statusCode)")
            }
            
            guard !data.isEmpty else {
                throw NetworkError.noData
            }
            
            do {
                let decoder = JSONDecoder()
                decoder.dateDecodingStrategy = .iso8601
                return try decoder.decode(T.self, from: data)
            } catch {
                throw NetworkError.decodingError(error.localizedDescription)
            }
            
        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.networkError(error.localizedDescription)
        }
    }
    
    private func buildURL(for endpoint: GitHubEndpoint) -> URL? {
        var components = URLComponents(string: baseURL + endpoint.path)
        
        if !endpoint.queryItems.isEmpty {
            components?.queryItems = endpoint.queryItems
        }
        
        return components?.url
    }
    
    private func buildRequest(url: URL, endpoint: GitHubEndpoint) -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        
        // Add headers
        request.setValue("application/vnd.github.v3+json", forHTTPHeaderField: "Accept")
        request.setValue("GitScout/1.0", forHTTPHeaderField: "User-Agent")
        
        // Add custom headers from endpoint
        for (key, value) in endpoint.headers {
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        return request
    }
}
