//
//  ProductDetailFeature.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct ProductDetailFeature {

    let client: NetworkRequesting

    init(client: NetworkRequesting) {
        self.client = client
    }

    func makeProductDetailView(baseDetails: Product) -> ProductDetailView {
        ProductDetailView(
            product: baseDetails,
            viewModel: ProductDetailViewModel(
                service: ProductDetailService(client: client)
            )
        )
    }
}
