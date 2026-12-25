//
//  RequestBuilderTests.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Testing
import Foundation
@testable import test

private struct FakeTokenProvider: AuthTokenProviding {
    let token: String?

    func getToken() -> String? { token }
}

@MainActor
struct RequestBuilderTests {

    @Test func queryIsAddedToURL() throws {
        // Arrange
        let builder = makeBuilder()
        let endpoint = Endpoint(
            path: "/users",
            query: [URLQueryItem(name: "page", value: "2")]
        )

        // Act
        let request = try builder.makeRequest(
            method: .get,
            endpoint: endpoint,
            body: nil,
            headers: [:]
        )

        // Assert
        #expect(request.url?.absoluteString == "https://api-staging.example.com/users?page=2")
    }

    @Test func bodySetsContentType() throws {
        // Arrange
        let builder = makeBuilder()

        // Act
        let request = try builder.makeRequest(
            method: .post,
            endpoint: Endpoint(path: "/users"),
            body: Data("{}".utf8),
            headers: [:]
        )

        // Assert
        #expect(request.value(forHTTPHeaderField: "Content-Type") == "application/json")
    }

    @Test func noBodyHasNoContentType() throws {
        // Arrange
        let builder = makeBuilder()

        // Act
        let request = try builder.makeRequest(
            method: .get,
            endpoint: Endpoint(path: "/users"),
            body: nil,
            headers: [:]
        )

        // Assert
        #expect(request.value(forHTTPHeaderField: "Content-Type") == nil)
    }

    @Test func callerCannotReplaceToken() throws {
        // Arrange
        let builder = makeBuilder()

        // Act
        let request = try builder.makeRequest(
            method: .get,
            endpoint: Endpoint(path: "/users"),
            body: nil,
            headers: ["Authorization": "fake"]
        )

        // Assert
        #expect(request.value(forHTTPHeaderField: "Authorization") == "Bearer abc")
    }

    @Test func unauthenticatedRequestHasNoToken() throws {
        // Arrange
        let builder = makeBuilder(authType: .unauthenticated)

        // Act
        let request = try builder.makeRequest(
            method: .get,
            endpoint: Endpoint(path: "/users"),
            body: nil,
            headers: [:]
        )

        // Assert
        #expect(request.value(forHTTPHeaderField: "Authorization") == nil)
    }

    @Test func missingTokenThrows() {
            // Arrange
        let builder = makeBuilder(token: nil)
        
            // Act
        let error = #expect(throws: NetworkError.self) {
            try builder.makeRequest(
                method: .get,
                endpoint: Endpoint(path: "/users"),
                body: nil,
                headers: [:]
            )
        }
        
            // Assert
        guard case .missingToken? = error else {
            Issue.record("Expected missingToken, got \(String(describing: error))")
            return
        }
    }

    @Test func authServiceUsesAuthURL() throws {
        // Arrange
        let builder = makeBuilder(service: .auth)

        // Act
        let request = try builder.makeRequest(
            method: .get,
            endpoint: Endpoint(path: "/login"),
            body: nil,
            headers: [:]
        )

        // Assert
        #expect(request.url?.absoluteString == "https://staging-auth.example.com/login")
    }

    @Test func methodAndBodyAreSet() throws {
        // Arrange
        let builder = makeBuilder()
        let body = Data(#"{"name":"Asha"}"#.utf8)

        // Act
        let request = try builder.makeRequest(
            method: .post,
            endpoint: Endpoint(path: "/users"),
            body: body,
            headers: [:]
        )

        // Assert
        #expect(request.httpMethod == "POST")
        #expect(request.httpBody == body)
    }

    @Test func callerCanOverrideAccept() throws {
        // Arrange
        let builder = makeBuilder()

        // Act
        let request = try builder.makeRequest(
            method: .get,
            endpoint: Endpoint(path: "/users"),
            body: nil,
            headers: ["Accept": "text/plain"]
        )

        // Assert
        #expect(request.value(forHTTPHeaderField: "Accept") == "text/plain")
    }

    private func makeBuilder(
        token: String? = "abc",
        service: BackendService = .mainModule,
        authType: AuthType = .authenticated
    ) -> RequestBuilder {
        RequestBuilder(
            environment: .staging,
            backendService: service,
            tokenProvider: FakeTokenProvider(token: token),
            authType: authType
        )
    }
}
