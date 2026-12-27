//
//  CartRepository.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import SwiftData
import Foundation
import os

final class CartRepository {
    private let context: ModelContext
    
    init(context: ModelContext) { self.context = context }
    
    func loadItems() -> [CartItem] {
        do {
            let descriptor = FetchDescriptor<CartModel>(
                sortBy: [SortDescriptor(\.createdAt)]
            )
            let storedItems = try context.fetch(descriptor)
            
            return storedItems.map {
                CartItem(
                    id: $0.productID,
                    quantity: $0.quantity,
                    price: $0.price,
                    title: $0.title,
                    thumbnail: $0.thumbnail,
                    stock: $0.stock
                )
            }
        } catch {
            Logger.app.error("Failed to load cart: \(error.localizedDescription)")
            return []
        }
    }
    
    func saveItem(_ item: CartItem) {
        do {
            if let model = try findModel(item.id) {
                model.quantity = item.quantity
            } else {
                let model = CartModel(
                    productID: item.id,
                    quantity: item.quantity,
                    price: item.price,
                    title: item.title,
                    thumbnail: item.thumbnail,
                    stock: item.stock
                )
                context.insert(model)
            }
            try context.save()
        } catch {
            Logger.app.error("Failed to save cart item: \(error.localizedDescription)")
        }
    }
    
    func deleteItem(_ id: Int) {
        do {
            guard let model = try findModel(id) else {
                return
            }
            context.delete(model)
            try context.save()
        } catch {
            Logger.app.error("Failed to delete cart item: \(error.localizedDescription)")
        }
    }
    
    func deleteAllItems() {
        do {
            let models = try context.fetch(FetchDescriptor<CartModel>())
            for model in models {
                context.delete(model)
            }
            try context.save()
        } catch {
            Logger.app.error("Failed to clear cart: \(error.localizedDescription)")
        }
    }
    
    private func findModel(_ id: Int) throws -> CartModel? {
        let descriptor = FetchDescriptor<CartModel>(
            predicate: #Predicate { $0.productID == id }
        )
        return try context.fetch(descriptor).first
    }
}
