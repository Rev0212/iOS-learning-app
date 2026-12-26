//
//  TokenProviding.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

protocol TokenProviding {
    func getToken() -> String?
    func removeToken() throws
    func saveToken(_ token: String) throws
}
