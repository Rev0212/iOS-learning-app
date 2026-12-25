//
//  AuthTokenProvider.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

struct AuthTokenProvider: AuthTokenProviding {

    //will be done later via keychain
    func getToken() -> String? {
        return "abcc"
    }
}
