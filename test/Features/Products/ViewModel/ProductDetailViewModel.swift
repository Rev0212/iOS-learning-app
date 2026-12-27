//
//  ProductDetailViewModel.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import Observation
import Foundation


@Observable
final class ProductDetailViewModel {
    
    private var cart: CartStore
    private var service: ProductDetailService
    var state: UIState<ProductDetail> = .loading
    
    
    init(service: ProductDetailService, cart: CartStore) {
        self.service = service
        self.cart = cart
    }
        
    func fetchProduct(id: Int) async {
        
        if case .success = state { return }
        state = .loading
        do{
            let res = try await service.getProductDetails(productId: id)
            state = .success(data: res)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
    
    func addProductToCart(product: ProductDetail, quantity: Int) -> Bool {
        guard quantity > 0, quantity <= product.stock else { return false }
        let cartProduct = makeCartItem(product, quantity: quantity)
        return cart.addItem(cartProduct)
    }
    
    private func makeCartItem(_ product: ProductDetail, quantity: Int) -> CartItem {
        CartItem(id: product.id,
                 quantity: quantity,
                 price: product.price,
                 title: product.title,
                 thumbnail: product.thumbnail,
                 stock: product.stock
        )
    }
}
