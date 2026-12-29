//
//  CartView.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import SwiftUI

struct CartView: View {
    
    let cart: CartStore
    
    var body: some View {
        
        Group {
            if cart.isEmpty {
                CartEmptyView()
            } else {
                List {
                    ForEach(cart.items) { item in
                        CartItemView(item: item, onIncrement: cart.increment, onDecrement: cart.decrement)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    cart.removeItem(item.id)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                    }
                }
                .safeAreaInset(edge: .bottom) {
                    CartTotalView(totalPrice: cart.totalPrice)
                }
            }
        }
        .navigationTitle("Cart")
    }
}


struct CartEmptyView: View {
    var body: some View {
        ContentUnavailableView(
            "Your cart is empty",
            systemImage: "cart",
            description: Text("Products you add will show up here.")
        )
    }
}

struct CartTotalView: View {
    let totalPrice: Double
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Total")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                Text(totalPrice, format: .currency(code: "USD"))
                    .font(.title2.weight(.semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
            }
            
            Spacer()
            
            Button("Checkout") {
                // Handle checkout
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(true)
        }
        .padding()
        .background(.regularMaterial)
    }
}

struct CartItemView: View {
    @Environment(ImageService.self) private var imageService
    let item: CartItem
    let onIncrement: (Int) -> Void
    let onDecrement: (Int) -> Void
    
    private var canIncrement: Bool {
        item.quantity < item.stock
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                AsyncImageView(url: item.thumbnail, imageService: imageService)
                    .background(Color(.tertiarySystemFill))
                    .clipShape(.rect(cornerRadius: 12))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.headline)
                        .lineLimit(2)
                    
                    HStack {
                        Text("\(item.price, format: .currency(code: "USD")) each")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Spacer()
                        
                        Text(
                            item.price * Double(item.quantity),
                            format: .currency(code: "USD")
                        )
                        .fontWeight(.semibold)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                    }
                }
            }
            
            HStack(spacing: 12) {
                // A nil action turns off that side of the stepper.
                Stepper(
                    "Quantity",
                    onIncrement: canIncrement ? { onIncrement(item.id) } : nil,
                    onDecrement: { onDecrement(item.id) }
                )
                .labelsHidden()
                
                Text("\(item.quantity)")
                    .font(.headline)
                    .monospacedDigit()
                
                Spacer()
                
                // A default-style button would react to taps anywhere on the row.
                Button("Buy Now") {
                    // Handle buy now
                }
                .buttonStyle(.bordered)
                .disabled(true)
            }
        }
        .padding(.vertical, 4)
    }
}
