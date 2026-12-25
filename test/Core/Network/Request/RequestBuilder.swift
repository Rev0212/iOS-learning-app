//
//  RequestBuilder.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Foundation

struct RequestBuilder {

    let environment: NetworkEnvironment
    let backendService: BackendService
    let tokenProvider: AuthTokenProviding
    let authType: AuthType

    private var baseURL: URL {
        switch backendService {
        case .auth:
            return environment.authBaseURL
        case .mainModule:
            return environment.userBaseURL
        }
    }

    private func makeURL(for endpoint: Endpoint) -> URL {
        let url = baseURL.appending(path: endpoint.path)
        return endpoint.query.isEmpty ? url : url.appending(queryItems: endpoint.query)
    }

    /// Header order matters: callers may override the defaults, but never the token.
    func makeRequest(
        method: HTTPMethod,
        endpoint: Endpoint,
        body: Data?,
        headers: [String: String]
    ) throws -> URLRequest {
        var request = URLRequest(url: makeURL(for: endpoint))
        request.httpMethod = method.rawValue

        request.setValue("application/json", forHTTPHeaderField: "Accept")

        if let body {
            request.httpBody = body
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        for (name, value) in headers {
            request.setValue(value, forHTTPHeaderField: name)
        }

        if authType == .authenticated {
            guard let token = tokenProvider.getToken() else {
                throw NetworkError.missingToken
            }
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        return request
    }
}
