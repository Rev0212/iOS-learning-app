//
//  CartStoreTests.swift
//  test
//
//  Created by Revanth A on 28/12/26.
//

import Testing
import SwiftData
@testable import test


@MainActor
struct CartStoreTests {
    private let container: ModelContainer
    private let cart: CartStore
    
    init() throws {
        container = try ModelContainer(
            for: CartModel.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )
        cart = CartStore(cartRepository: CartRepository(context: container.mainContext))
    }
    
    @Test func addingTheSameProductTwiceAddsTheQuantities() {
         _ = cart.addItem(
            CartItem(id: 1, quantity: 2, price: 3.3, title: "Test Product", thumbnail: "", stock: 10)
        )
        _ = cart.addItem(
            CartItem(id: 1, quantity: 3, price: 3.3, title: "Test Product", thumbnail: "", stock: 10)
        )
        
        let totalQuantity = cart.items.first(where: { $0.id == 1 })?.quantity
        
        #expect(totalQuantity == 5)
        #expect(cart.items.count == 1)
    }
    
    @Test func addingMoreThanTheStockChangesNothing() {
        _ = cart.addItem(
        CartItem(id: 1, quantity: 3, price: 3.3, title: "Test Product", thumbnail: "", stock: 4)
        )
    
    
        let resForSecond = cart.addItem(
        makeItem(quantity: 3, stock: 4)
        )
        
    
        let totalQuantity = cart.items.first(where: { $0.id == 1 })?.quantity
        
        #expect(totalQuantity == 3)
        #expect(resForSecond == false)
        
}
    
    @Test func addingUpToTheStockIsAllowed() {
        
        _ = cart.addItem(
            makeItem(quantity: 3, stock: 4)
        )
    
        let resForSecond = cart.addItem(
            makeItem(quantity: 1, stock: 4)
        )
        
        #expect(cart.totalQuantity == 4)
        #expect(resForSecond == true)
    }
    
    @Test func decrementingBelowOneMustDeleteTheItem() {
        _ = cart.addItem(makeItem(quantity: 3, stock: 4))
        cart.decrement(1)
        cart.decrement(1)
        
        #expect(cart.totalQuantity == 1)
        
        cart.decrement(1)
        
        #expect(cart.items.isEmpty)
    
    }
    
    @Test func totalPriceIsTheSumOfTheCosts() {
        _ = cart.addItem(makeItem(id: 10,quantity: 2, stock: 4))
        _ = cart.addItem(makeItem(quantity: 1, stock: 4))
        
        #expect(cart.totalPrice == 9)
    }
    
    @Test func incrementAfterTheStockLimit() {
        _ = cart.addItem(makeItem(quantity: 2, stock: 4))
        cart.increment(1)
        #expect(cart.items.first?.quantity == 3)
        cart.increment(1)
        #expect(cart.items.first?.quantity == 4)
        cart.increment(1)
        #expect(cart.items.first?.quantity == 4)
    }
    
    @Test func clearingEmptiesTheCart() {
        _ = cart.addItem(makeItem(quantity: 2, stock: 4))
        cart.clear()
        #expect(cart.items.isEmpty)
    }
    
    @Test func clearedCartStaysEmptyAfterARestart() {
        _ = cart.addItem(makeItem(quantity: 3))
        cart.clear()
        
        let reopened = CartStore(
            cartRepository: CartRepository(context: container.mainContext)
        )
        
        #expect(reopened.totalQuantity == 0)
    }
    
    @Test func cartIsStillThereAfterARestart() {
        _ = cart.addItem(makeItem(id: 1, quantity: 3))
        _ = cart.addItem(makeItem(id: 2, quantity: 1))
        
        let reopened = CartStore(
            cartRepository: CartRepository(context: container.mainContext)
        )
        
        #expect(reopened.items.map(\.id) == [1, 2])
        #expect(reopened.totalQuantity == 4)
    }
    
    @Test func removedItemStaysGoneAfterARestart() {
        _ = cart.addItem(makeItem(id: 1, quantity: 3))
        _ = cart.addItem(makeItem(id: 2, quantity: 1))
        cart.removeItem(1)
        
        #expect(cart.items.map(\.id) == [2])
        
        let reopened = CartStore(
            cartRepository: CartRepository(context: container.mainContext)
        )
        
        #expect(reopened.items.map(\.id) == [2])
    }
    
    private func makeItem(id: Int = 1, quantity: Int, stock: Int = 10) -> CartItem {
        CartItem(id: id, quantity: quantity, price: 3, title: "Test Product", thumbnail: "", stock: stock)
    }

}
