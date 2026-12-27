//
//  ProductDetailFeature.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct ProductDetailFeature {

    let client: NetworkRequesting
    let cart: CartStore

    init(client: NetworkRequesting, cart: CartStore) {
        self.client = client
        self.cart = cart
    }

    func makeProductDetailView(baseDetails: Product) -> ProductDetailView {
        ProductDetailView(
            product: baseDetails,
            viewModel: ProductDetailViewModel(
                service: ProductDetailService(client: client),
                cart: cart
                
            )
        )
    }
}
