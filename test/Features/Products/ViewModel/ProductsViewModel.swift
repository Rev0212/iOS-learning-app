//
//  ProductsViewModel.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

import Observation
import Foundation
import os

@Observable
final class ProductsViewModel : Observable {
    
    private var service:  ProductService
    private(set) var state: UIState<[Product]> = .loading
    private(set) var hasMore = false
    private var isLoadingMore = false
    
    private(set) var searchResults: [Product]?
    private var searchTask: Task<Void, Never>?
    
    private var numberOfProductsInEachPage: Int = 10
    
    init(service: ProductService) {
        self.service = service
    }
    
    func loadProducts() async {
        if case .success = state { return }
            state = .loading
            do {
                let res = try await service.fetchProducts(limit: numberOfProductsInEachPage, skip: 0)
                hasMore = res.count == numberOfProductsInEachPage
                state = .success(data: res)
            } catch {
                state = .error(error.localizedDescription)
            }
    }
    
    func loadMore() async {
        guard case .success(let current) = state, hasMore, !isLoadingMore else { return }
        isLoadingMore = true
        defer { isLoadingMore = false }
        
        do {
            let next = try await service.fetchProducts(limit: numberOfProductsInEachPage, skip: current.count)
            // A refresh may have replaced the list while we waited
            guard case .success(let latest) = state, latest.count == current.count else { return }
            hasMore = next.count == numberOfProductsInEachPage
            state = .success(data: latest + next)
        } catch {
            // keep showing the products we have
        }
    }
    
    func refresh() async {
        do {
            let products = try await service.fetchProducts(limit: numberOfProductsInEachPage, skip: 0)
            hasMore = products.count == numberOfProductsInEachPage
            state = .success(data: products)
        } catch {
                // keep showing the old products
        }
        
    }
    
    func search(_ text: String) {
        searchTask?.cancel()
        
        guard !text.isEmpty else {
            searchResults = nil
            return
        }
        
        searchTask = Task {
            do {
                try await Task.sleep(for: .milliseconds(300))
                async let products = service.searchProducts(q: text)
                let results = try await products
                guard !Task.isCancelled else {
                    return
                }
                searchResults = results
            } catch is CancellationError {
                Logger.app.debug("Search cancelled before the request")
            } catch let error as URLError where error.code == .cancelled {
                Logger.app.debug("Search request cancelled")
            } catch {
                Logger.app.error("Search failed: \(error)")
            }
        }
    }
    
}
