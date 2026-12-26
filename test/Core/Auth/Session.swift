//
//  Session.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Observation

@Observable
final class Session {

    private(set) var isLoggedIn: Bool
    private let tokenStore: TokenProviding

    init(tokenStore: TokenProviding) {
        self.tokenStore = tokenStore
        self.isLoggedIn = tokenStore.getToken() != nil
    }

    func didLogIn() {
        isLoggedIn = true
    }

    func logOut() throws {
        try tokenStore.removeToken()
        isLoggedIn = false
    }
}
