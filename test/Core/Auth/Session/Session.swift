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
    private(set) var user: User?
    private let tokenStore: TokenProviding
    private let storage: StorageManaging

    init(tokenStore: TokenProviding, storage: StorageManaging) {
        self.tokenStore = tokenStore
        self.storage = storage
        self.isLoggedIn = tokenStore.getToken() != nil
        self.user = storage.get(forKey: StorageKey.user)
    }

    func didLogIn(user: User) {
        storage.set(user, forKey: StorageKey.user)
        self.user = user
        isLoggedIn = true
    }

    func logOut() throws {
        try tokenStore.removeToken()
        storage.remove(forKey: StorageKey.user)
        user = nil
        isLoggedIn = false
    }
}
