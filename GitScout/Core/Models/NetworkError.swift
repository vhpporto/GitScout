//
//  NetworkError.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

enum NetworkError: LocalizedError, Equatable {
    case invalidURL
    case noData
    case decodingError(String)
    case networkError(String)
    case rateLimitExceeded
    case notFound
    case unauthorized
    case serverError(Int)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data received"
        case .decodingError(let message):
            return "Failed to decode data: \(message)"
        case .networkError(let message):
            return "Network error: \(message)"
        case .rateLimitExceeded:
            return "API rate limit exceeded. Please try again later."
        case .notFound:
            return "Resource not found"
        case .unauthorized:
            return "Unauthorized access"
        case .serverError(let code):
            return "Server error (code: \(code))"
        case .unknown:
            return "An unknown error occurred"
        }
    }
    
    var userFriendlyMessage: String {
        switch self {
        case .invalidURL, .noData, .decodingError, .unknown:
            return "Something went wrong. Please try again."
        case .networkError:
            return "Please check your internet connection and try again."
        case .rateLimitExceeded:
            return "Too many requests. Please wait a moment and try again."
        case .notFound:
            return "User not found."
        case .unauthorized:
            return "Access denied."
        case .serverError:
            return "Server is temporarily unavailable. Please try again later."
        }
    }
}
