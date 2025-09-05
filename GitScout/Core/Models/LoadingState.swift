//
//  LoadingState.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import Foundation

enum LoadingState: Equatable {
    case idle
    case loading
    case loaded
    case error(NetworkError)
    
    var isLoading: Bool {
        if case .loading = self {
            return true
        }
        return false
    }
    
    var error: NetworkError? {
        if case .error(let error) = self {
            return error
        }
        return nil
    }
}
