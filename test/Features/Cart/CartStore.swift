//
//  CartStore.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//


import Observation
import os

@Observable
final class CartStore {
    
    private(set) var items: [CartItem] = []
    
    var totalQuantity: Int {
        items.reduce(0) { $0 + $1.quantity }
    }
    
    var totalPrice: Double {
        items.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }
    
    var isEmpty: Bool {
        items.isEmpty
    }
    
    /// Returns `false` and changes nothing if the cart would hold more than the stock.
    @discardableResult
    func addItem(_ item: CartItem) -> Bool {
        let quantityInCart = items.first(where: { $0.id == item.id })?.quantity ?? 0
        guard quantityInCart + item.quantity <= item.stock else {
            return false
        }
        
        if let index = items.firstIndex(where: {$0.id == item.id}) {
            items[index].quantity += item.quantity
        } else {
            items.append(item)
        }
        
        Logger.app.info("Added item: \(item.title)")
        return true
    }
    
    func removeItem(_ id: Int) {
        if let index = items.firstIndex(where: {$0.id == id}) {
            items.remove(at: index)
        }
    }
    
    func clear() {
        guard !items.isEmpty else {
            return
        }
        
        items.removeAll()
    }
    
    func increment(_ id: Int) {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return
        }
        
        guard items[index].quantity < items[index].stock else {
            return
        }
        
        items[index].quantity += 1
    }
    
    func decrement(_ id: Int) {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return
        }
        
        if items[index].quantity <= 1 {
            items.remove(at: index)
        } else {
            items[index].quantity -= 1
        }
    }
    
}
