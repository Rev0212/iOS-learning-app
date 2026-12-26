//
//  MainView.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import SwiftUI


struct MainView: View {

    
    let productFeature: ProductFeature
    @State private var router = Router()
    
    
    var body: some View {
        NavigationStack(path: $router.path) {
            productFeature.makeProductView()
        }
        .environment(router)
    }
    
}
