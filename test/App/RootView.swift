//
//  RootView.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import SwiftUI

struct RootView: View {

    private let container: AppContainer

    init(container: AppContainer) {
        self.container = container
    }

    var body: some View {
        if container.session.isLoggedIn {
            MainView(productFeature: container.productFeature)
                .environment(container.session)
        } else {
            container.loginFeature.makeLoginView()
        }
    }
}
