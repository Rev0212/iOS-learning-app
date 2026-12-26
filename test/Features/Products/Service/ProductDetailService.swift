//
//  ProductDetailService.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct ProductDetailService {
    
    private let client: NetworkRequesting
    
    init(client: NetworkRequesting) {
        self.client = client
    }
    
    func getProductDetails(productId: Int) async throws -> ProductDetail {
        let res = try await client.get(
            endpoint: Endpoints.productDetails(productId),
            headers: [:],
            responseType: ProductDetail.self
        )
        return res
    }
    
    enum Endpoints {
        static func productDetails(_ id: Int) -> Endpoint  {
            Endpoint(path: "/products/\(id)")
        }
    }
    
}
