//
//  NetworkError.swift
//  test
//
//  Created by Revanth A on 24/12/26.
//

import Foundation

enum NetworkError: Error {
    case missingToken
    case transport(URLError)
    case invalidResponse
    case badRequest(Data)
    case unauthorized(Data)
    case forbidden(Data)
    case notFound(Data)
    case serverError(statusCode: Int, Data)
    case unexpectedStatusCode(Int, Data)
    case decoding(DecodingError)
    
}
