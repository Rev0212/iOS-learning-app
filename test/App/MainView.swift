//
//  MainView.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import SwiftUI


struct MainView: View {
    
    let container: AppContainer

    
    @State private var selectedTab: AppTab = .Products
    @State private var productsRouter = Router()
    @State private var cartRouter = Router()
    @State private var profileRouter = Router()
    
    var body: some View {
        
        TabView(selection: $selectedTab) {
            
            Tab("Products", systemImage: "square.grid.2x2", value: .Products) {
                NavigationStack(path: $productsRouter.path) {
                    container.productFeature.makeProductView()
                        .navigationDestination(for: ProductRoute.self) { route in
                            switch route {
                            case .detail(let product):
                                container.productDetailFeature.makeProductDetailView(baseDetails: product)
                            }
                        }
                }
                .environment(productsRouter)
            }
            
            Tab("Cart", systemImage: "cart", value: .Cart) {
                NavigationStack(path: $cartRouter.path) {
                    container.cartFeature.makeCartView()
                }
                .environment(cartRouter)
            }
            .badge(container.cart.totalQuantity) 
            
            Tab("Profile", systemImage: "person", value: .Profile) {
                NavigationStack(path: $profileRouter.path) {
                    container.profileFeature.makeProfileView()
                }
                .environment(profileRouter)
            }
        }
        .environment(container.imageService)
    }
}
