//
//  ResponseHandlerTests.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Testing
import Foundation
@testable import test

private struct Person: Decodable {
    let name: String
}

@MainActor
struct ResponseHandlerTests {

    private let handler = ResponseHandler()

    // MARK: - validate

    @Test func successStatusDoesNotThrow() throws {
        let response = try makeResponse(status: 200)

        // If this throws, the test fails, so no #expect is needed.
        try handler.validate(response, data: Data())
    }

    @Test func notFoundThrows() throws {
        // Arrange
        let response = try makeResponse(status: 404)

        // Act
        let error = #expect(throws: NetworkError.self) {
            try handler.validate(response, data: Data())
        }

        // Assert
        guard case .notFound? = error else {
            Issue.record("Expected notFound, got \(String(describing: error))")
            return
        }
    }

    @Test func badRequestKeepsBody() throws {
        // Arrange
        let response = try makeResponse(status: 400)
        let serverMessage = Data("email is invalid".utf8)

        // Act
        let error = #expect(throws: NetworkError.self) {
            try handler.validate(response, data: serverMessage)
        }

        // Assert
        guard case .badRequest(let body)? = error else {
            Issue.record("Expected badRequest, got \(String(describing: error))")
            return
        }
        #expect(body == serverMessage)
    }

    @Test func unknownStatusThrows() throws {
        // Arrange
        let response = try makeResponse(status: 422)

        // Act
        let error = #expect(throws: NetworkError.self) {
            try handler.validate(response, data: Data())
        }

        // Assert
        guard case .unexpectedStatusCode(let statusCode, _)? = error else {
            Issue.record("Expected unexpectedStatusCode, got \(String(describing: error))")
            return
        }
        #expect(statusCode == 422)
    }

    // MARK: - decode

    @Test func validJSONDecodes() throws {
        // Arrange
        let json = Data(#"{"name":"Asha"}"#.utf8)

        // Act
        let person = try handler.decode(json, as: Person.self)

        // Assert
        #expect(person.name == "Asha")
    }

    @Test func invalidJSONThrows() {
        // Act
        let error = #expect(throws: NetworkError.self) {
            try handler.decode(Data("not json".utf8), as: Person.self)
        }

        // Assert
        guard case .decoding? = error else {
            Issue.record("Expected decoding, got \(String(describing: error))")
            return
        }
    }

    @Test func emptyResponseDecodesWithNoData() throws {
        // A 204 has no body. If this throws, the test fails.
        _ = try handler.decode(Data(), as: EmptyResponse.self)
    }

    // MARK: - Helpers

    private func makeResponse(status: Int) throws -> HTTPURLResponse {
        let url = try #require(URL(string: "https://example.com"))
        return try #require(
            HTTPURLResponse(url: url, statusCode: status, httpVersion: nil, headerFields: nil)
        )
    }
}
