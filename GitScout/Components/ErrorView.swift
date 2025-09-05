//
//  ErrorView.swift
//  GitScout
//
//  Created on 5 de setembro de 2025.
//

import SwiftUI

struct ErrorView: View {
    let error: NetworkError
    let retryAction: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 50))
                .foregroundColor(.orange)
                .accessibilityLabel("Error icon")
            
            VStack(spacing: 8) {
                Text("Oops! Something went wrong")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                
                Text(error.userFriendlyMessage)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Button("Try Again") {
                retryAction()
            }
            .buttonStyle(.borderedProminent)
            .accessibilityLabel("Retry button")
            .accessibilityHint("Double tap to retry the failed operation")
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Error: \(error.userFriendlyMessage)")
    }
}

#Preview {
    ErrorView(error: .networkError("No internet connection")) {
        print("Retry tapped")
    }
}

#Preview("Rate Limit Error") {
    ErrorView(error: .rateLimitExceeded) {
        print("Retry tapped")
    }
}

#Preview("Not Found Error") {
    ErrorView(error: .notFound) {
        print("Retry tapped")
    }
}
