//
//  NetworkClient.swift
//  test
//
//  Created by Revanth A on 24/12/26.
//

import Foundation
import os

@MainActor
struct NetworkClient: NetworkRequesting {

    private let backendService: BackendService
    private let session: URLSession
    private let requestBuilder: RequestBuilder
    private let responseHandler = ResponseHandler()

    init(
        env: NetworkEnvironment,
        service: BackendService,
        tokenProvider: AuthTokenProviding,
        authType: AuthType,
        session: URLSession = .shared
    ) {
        self.backendService = service
        self.session = session
        self.requestBuilder = RequestBuilder(
            environment: env,
            backendService: service,
            tokenProvider: tokenProvider,
            authType: authType
        )
    }

    func get<Response: Decodable>(
        endpoint: Endpoint,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response {
        try await request(
            method: .get,
            endpoint: endpoint,
            body: nil,
            headers: headers,
            responseType: responseType
        )
    }

    func post<Request: Encodable, Response: Decodable>(
        endpoint: Endpoint,
        body: Request,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response {
        try await request(
            method: .post,
            endpoint: endpoint,
            body: JSONEncoder().encode(body),
            headers: headers,
            responseType: responseType
        )
    }

    func put<Request: Encodable, Response: Decodable>(
        endpoint: Endpoint,
        body: Request,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response {
        try await request(
            method: .put,
            endpoint: endpoint,
            body: JSONEncoder().encode(body),
            headers: headers,
            responseType: responseType
        )
    }

    func patch<Request: Encodable, Response: Decodable>(
        endpoint: Endpoint,
        body: Request,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response {
        try await request(
            method: .patch,
            endpoint: endpoint,
            body: JSONEncoder().encode(body),
            headers: headers,
            responseType: responseType
        )
    }

    func delete<Response: Decodable>(
        endpoint: Endpoint,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response {
        try await request(
            method: .delete,
            endpoint: endpoint,
            body: nil,
            headers: headers,
            responseType: responseType
        )
    }
}


// MARK: - Sending

private extension NetworkClient {

    var logsBody: Bool { backendService != .auth }

    func request<T: Decodable>(
        method: HTTPMethod,
        endpoint: Endpoint,
        body: Data?,
        headers: [String: String],
        responseType: T.Type
    ) async throws -> T {
        let request = try requestBuilder.makeRequest(method: method, endpoint: endpoint, body: body, headers: headers)

        do {
            Logger.network.logRequest(request, logsBody: logsBody)
            let (data, response) = try await fetch(request)
            Logger.network.logResponse(response, data: data, for: request, logsBody: logsBody)
            try responseHandler.validate(response, data: data)
            return try responseHandler.decode(data, as: responseType)
        } catch {
            Logger.network.logFailure(error, for: request)
            throw error
        }
    }

    func fetch(_ request: URLRequest) async throws -> (Data, URLResponse) {
        do {
            return try await session.data(for: request)
        } catch let error as URLError where error.code != .cancelled {
            throw NetworkError.transport(error)
        }
    }
}
