//
//  ProductDetailView.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import SwiftUI

struct ProductDetailView: View {

    let product: Product
    @State private var viewModel: ProductDetailViewModel
    @State private var toastMessage: String? = nil

    init(product: Product, viewModel: ProductDetailViewModel) {
        self.product = product
        self.viewModel = viewModel
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ProductImagePager(urls: imageURLs)

                VStack(alignment: .leading, spacing: 8) {
                    Text(product.title)
                        .font(.title2.weight(.semibold))
                    Text(product.price, format: .currency(code: "USD"))
                        .font(.title3)
                }

                if let detail = productDetail {
                    AddToCartSection(stock: detail.stock) { quantity in
                        let isAdded = viewModel.addProductToCart(product: detail, quantity: quantity)
                        withAnimation(.spring()) {
                            toastMessage = isAdded ? "Item added to cart" : "Only \(detail.stock) in stock"
                        }
                    }
                }

                switch viewModel.state {
                case .loading:
                    ProgressView()
                        .frame(maxWidth: .infinity)
                case .error:
                    errorSection
                case .success(let detail):
                    ProductInfoSection(detail: detail)
                    ProductReviewsSection(reviews: detail.reviews)
                }
            }
            .padding()
        }
        .navigationTitle(product.title)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.fetchProduct(id: product.id)
        }
        .overlay(alignment: .bottom){
            if let toastMessage = toastMessage {
                Text(toastMessage)
                    .padding(12)
                    .background(.regularMaterial, in: .capsule)
                    .padding(.bottom, 16)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .task(id: toastMessage) {
            guard toastMessage != nil else {
                return
            }
            
            do {
                try await Task.sleep(for: .seconds(2))
                withAnimation(.spring()) {
                    toastMessage = nil
                }
            } catch {
                    // Task was cancelled.
            }
        }
    }

    // The list's thumbnail is shown until the full images arrive.
    private var imageURLs: [String] {
        if case .success(let detail) = viewModel.state, !detail.images.isEmpty {
            return detail.images
        }
        return [product.thumbnail]
    }
    
    private var productDetail: ProductDetail? {
        if case .success(let detail) = viewModel.state {
            return detail
        }
        return nil
    }

    private var errorSection: some View {
        VStack(spacing: 12) {
            Text("Couldn't load the details")
                .font(.headline)
            Text("Check your connection and try again.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button("Retry") {
                Task { await viewModel.fetchProduct(id: product.id) }
            }
            .buttonStyle(.bordered)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct AddToCartSection: View {

    let stock: Int
    let onAdd: (Int) -> Void

    @State private var quantity = 1

    private var isInStock: Bool { stock > 0 }

    var body: some View {
        VStack(spacing: 16) {
            if isInStock {
                Stepper("Quantity: \(quantity)", value: $quantity, in: 1...stock)
            }

            Button {
                onAdd(quantity)
                quantity = 1
            } label: {
                Text(isInStock ? "Add to cart" : "Out of stock")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(!isInStock)
        }
    }
}

private struct ProductImagePager: View {

    let urls: [String]
    @State private var currentIndex = 0

    var body: some View {
        VStack(spacing: 12) {
            TabView(selection: $currentIndex) {
                ForEach(urls.indices, id: \.self) { index in
                    productImage(urls[index])
                        .padding(24)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 320)
            .background(Color(.secondarySystemBackground), in: .rect(cornerRadius: 24))

            if urls.count > 1 {
                pageDots
            }
        }
    }

    private var pageDots: some View {
        HStack(spacing: 8) {
            ForEach(urls.indices, id: \.self) { index in
                Capsule()
                    .fill(index == currentIndex ? Color.accentColor : Color(.systemGray3))
                    .frame(width: index == currentIndex ? 20 : 8, height: 8)
            }
        }
        .frame(maxWidth: .infinity)
        .animation(.snappy, value: currentIndex)
        .accessibilityElement()
        .accessibilityLabel("Image \(currentIndex + 1) of \(urls.count)")
    }

    private func productImage(_ url: String) -> some View {
        AsyncImage(url: URL(string: url)) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFit()
            } else if phase.error != nil {
                Image(systemName: "photo")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
            } else {
                ProgressView()
            }
        }
    }
}

private struct ProductInfoSection: View {

    let detail: ProductDetail

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(spacing: 16) {
                Label {
                    Text(detail.rating, format: .number.precision(.fractionLength(1)))
                } icon: {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                }

                Text(stockText)
                    .foregroundStyle(detail.stock > 0 ? .green : .red)
            }
            .font(.subheadline.weight(.medium))

            Text(detail.description)
                .foregroundStyle(.secondary)

            VStack(spacing: 12) {
                if let brand = detail.brand {
                    LabeledContent("Brand", value: brand)
                    Divider()
                }
                LabeledContent("Category", value: categoryName)
                Divider()
                LabeledContent("Shipping", value: detail.shippingInformation)
            }
        }
    }

    private var stockText: String {
        detail.stock > 0 ? "\(detail.stock) in stock" : "Out of stock"
    }

    // The API sends "mens-shirts", so show it as "Mens Shirts".
    private var categoryName: String {
        detail.category.replacingOccurrences(of: "-", with: " ").capitalized
    }
}

private struct ProductReviewsSection: View {

    let reviews: [Review]

    var body: some View {
        if !reviews.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Text("Reviews")
                    .font(.headline)

                // Reviews have no id in the API, so use their position.
                ForEach(reviews.indices, id: \.self) { index in
                    ReviewRow(review: reviews[index])
                }
            }
        }
    }
}

private struct ReviewRow: View {

    let review: Review

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(review.reviewerName)
                    .font(.subheadline.weight(.semibold))
                Spacer()
                Label("\(review.rating)", systemImage: "star.fill")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .accessibilityLabel("\(review.rating) out of 5 stars")
            }
            Text(review.comment)
                .font(.subheadline)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemBackground), in: .rect(cornerRadius: 16))
    }
}
