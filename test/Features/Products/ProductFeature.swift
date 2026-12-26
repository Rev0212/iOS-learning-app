//
//  FeatureProduct.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

struct ProductFeature {
    
    let client: NetworkRequesting
    
    func makeProductView() -> ProductView {
        ProductView(
            viewModel: ProductsViewModel(
                service: ProductService(client: client),
            )
        )
    }
}
