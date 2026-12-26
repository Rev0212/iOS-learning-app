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
    
    
    private var service: ProductDetailService
    var state: UIState<ProductDetail> = .loading
    
    
    init(service: ProductDetailService) {
        self.service = service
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
}
