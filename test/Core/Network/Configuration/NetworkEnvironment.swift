//
//  NetworkEnvironment.swift
//  test
//
//  Created by Revanth A on 24/12/26.
//

import Foundation

enum NetworkEnvironment {
    case development
    case staging
    case production

    var authBaseURL: URL {
        switch self {
        case .development:
            return URL(string: "https://dev-auth.example.com")!
        case .staging:
            return URL(string: "https://dummyjson.com")!
        case .production:
            return URL(string: "https://auth.example.com")!
        }
    }

    var mainBaseURL: URL {
        switch self {
        case .development:
            return URL(string: "https://api-dev.example.com")!
        case .staging:
            return URL(string: "https://dummyjson.com")!
        case .production:
            return URL(string: "https://api.example.com")!
        }
    }
}
