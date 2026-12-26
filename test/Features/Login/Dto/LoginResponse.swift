//
//  LoginResponse.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

struct LoginResponse: Decodable {
    let accessToken: String
    let username: String
    let email: String
}
