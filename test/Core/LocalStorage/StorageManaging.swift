//
//  StorageManaging.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//


import Foundation

protocol StorageManaging {
    func set<T: Encodable>(_ value: T, forKey key: String)
    func get<T: Decodable>(forKey key: String) -> T?
    func remove(forKey key: String)
}
