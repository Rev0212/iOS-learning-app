//
//  ResponseHandler.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Foundation

struct ResponseHandler {

    func validate(_ response: URLResponse, data: Data) throws {
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        let statusCode = httpResponse.statusCode

        switch statusCode {
        case 200..<300:
            return
        case 400:
            throw NetworkError.badRequest(data)
        case 401:
            throw NetworkError.unauthorized(data)
        case 403:
            throw NetworkError.forbidden(data)
        case 404:
            throw NetworkError.notFound(data)
        case 500..<600:
            throw NetworkError.serverError(statusCode: statusCode, data)
        default:
            throw NetworkError.unexpectedStatusCode(statusCode, data)
        }
    }

    func decode<T: Decodable>(_ data: Data, as type: T.Type) throws -> T {
        if let empty = EmptyResponse() as? T {
            return empty
        }

        do {
            return try JSONDecoder().decode(type, from: data)
        } catch let error as DecodingError {
            throw NetworkError.decoding(error)
        }
    }
}
