//
//  ResponseDto.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct ProductDetail: Decodable {
    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let brand: String?
    let shippingInformation: String
    let images: [String]
    let reviews: [Review]
    let thumbnail: String
    
}

struct Review: Decodable {
    let rating: Int
    let comment: String
    let date: String
    let reviewerName: String
}
