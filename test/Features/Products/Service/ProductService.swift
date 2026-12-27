//
//  ProductService.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

import Foundation

struct ProductService {
    
    private var client: NetworkRequesting
    
    init(client: NetworkRequesting) {
        self.client = client
    }
    
    func fetchProducts(limit: Int, skip: Int) async throws -> [Product] {
        let res = try await client.get(endpoint: Endpoints.fetchProducts(limit: limit, skip: skip), headers: [:], responseType: ProductsResponse.self)
        return res.products
    }
    
    func searchProducts(q: String) async throws -> [Product] {
        let res = try await client.get(endpoint: Endpoints.searchProducts(q: q), headers: [:], responseType: ProductsResponse.self)
        return res.products
    }
    
    
    enum Endpoints {
        
        static func fetchProducts(limit: Int, skip: Int) -> Endpoint {
            Endpoint(
                path: "/products",
                query: [
                    URLQueryItem(name: "limit", value: String(limit)),
                    URLQueryItem(name: "skip", value: String(skip))
                ]
            )
        }
        
        static func searchProducts(q: String) -> Endpoint {
            Endpoint(
                path: "/products/search",
                query: [
                    URLQueryItem(name: "q", value: q)
                ]
            )
        }
    }
}
