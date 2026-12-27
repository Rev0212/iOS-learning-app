//
//  CartFeature.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct CartFeature {
 
    private let cart: CartStore
    
    init(cart: CartStore) {
        self.cart = cart
    }
    
    
    func makeCartView() -> CartView {
        CartView(cart: cart)
    }
}
