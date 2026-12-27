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
    
    func addItem(_ item: CartItem) {
        if let index = items.firstIndex(where: {$0.id == item.id}) {
            items[index].quantity += item.quantity
        } else {
            items.append(item)
        }
        
        Logger.app.info("Added item: \(item.title)")
    }
    
    func removeItem(_ item: CartItem) {
        if let index = items.firstIndex(where: {$0.id == item.id}) {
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
