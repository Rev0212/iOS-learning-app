//
//  CartItem.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct CartItem: Codable {
    let id: Int
    var quantity: Int
    let price: Double
    let title: String
    let thumbnail: String
}
