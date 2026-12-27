//
//  CartModel.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import SwiftData
import Foundation

@Model
final class CartModel {
    @Attribute(.unique) var productID: Int
    var quantity: Int
    
    var price: Double
    var title: String
    var thumbnail: String
    var stock: Int
    
    var createdAt: Date
    
    init(
        productID: Int,
        quantity: Int = 1,
        price: Double,
        title: String,
        thumbnail: String,
        stock: Int,
        createdAt: Date = .now
    ) {
        self.productID = productID
        self.quantity = quantity
        self.price = price
        self.title = title
        self.thumbnail = thumbnail
        self.stock = stock
        self.createdAt = createdAt
    }
}
