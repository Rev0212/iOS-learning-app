//
//  ProductResponse.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//


struct ProductsResponse: Decodable {
    let products: [Product]
}

struct Product: Decodable, Identifiable, Hashable {
    let id: Int
    let title: String
    let price: Double
    let thumbnail: String
}
