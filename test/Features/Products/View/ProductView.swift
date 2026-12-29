//
//  ProductView.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

import SwiftUI


struct ProductView: View {
    
    @State var viewModel: ProductsViewModel
    @State private var searchText = ""
    
    init(viewModel: ProductsViewModel) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        VStack {
            if let results = viewModel.searchResults {
                searchContent(results)
            } else {
                productsContent
            }
        }
        .searchable(text: $searchText)
        .onChange(of: searchText) { _, newValue in
            viewModel.search(newValue)
        }
        .navigationTitle("Products")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadProducts()
        }
    }
    
    @ViewBuilder
    private var productsContent: some View {
        switch viewModel.state {
        case .error(_):
            ErrorView(retry: viewModel.loadProducts)
        case .loading:
            ProgressView()
        case .success(let data):
            ProductSuccessView(
                products: data,
                hasMore: viewModel.hasMore,
                onRefresh: viewModel.refresh,
                onLoadMore: viewModel.loadMore
            )
        }
    }
    
    @ViewBuilder
    private func searchContent(_ results: [Product]) -> some View {
        if results.isEmpty {
            ContentUnavailableView.search(text: searchText)
        } else {
            ProductSuccessView(
                products: results,
                hasMore: false,
                onRefresh: { viewModel.search(searchText) },
                onLoadMore: {}
            )
        }
    }
}

struct ProductSuccessView: View {
    
    @Environment(Router.self) private var router
    
    let products: [Product]
    let hasMore: Bool
    let onRefresh: () async -> Void
    let onLoadMore: () async -> Void
    
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 16) {
                ForEach(products) { product in
                    
                    ProductRow(product: product) {
                        router.push(ProductRoute.detail(product: product))
                    }
                    
                    Divider()
                }
                
                if hasMore {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .task(id: products.count) { await onLoadMore() }
                }
            }
            .padding(.horizontal)
        }
        .refreshable { await onRefresh() }
    }
}

struct ProductRow: View {
    @Environment(ImageService.self) private var imageService
    let product: Product
    let onclick: () -> Void
    
    var body: some View {
        HStack(alignment: .center) {
            AsyncImageView(url: product.thumbnail, imageService: imageService)
            
            VStack(alignment: .leading) {
                Text(product.title)
                Text(product.price, format: .currency(code: "USD"))
            }
            
            Spacer()
            
            Button(action: {
                onclick()
            }) {
                Image(systemName: "chevron.right")
                    .foregroundStyle(.black)
                    .padding(.trailing, 16)
            }
          
        }
        .frame(maxWidth: .infinity)
    }
    
   
}
