//
//  NetworkRequesting.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

protocol NetworkRequesting {

    func get<Response: Decodable>(
        endpoint: Endpoint,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response

    func post<Request: Encodable, Response: Decodable>(
        endpoint: Endpoint,
        body: Request,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response

    func put<Request: Encodable, Response: Decodable>(
        endpoint: Endpoint,
        body: Request,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response

    func patch<Request: Encodable, Response: Decodable>(
        endpoint: Endpoint,
        body: Request,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response

    func delete<Response: Decodable>(
        endpoint: Endpoint,
        headers: [String: String],
        responseType: Response.Type
    ) async throws -> Response
    
}
