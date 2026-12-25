//
//  testApp.swift
//  test
//
//  Created by Revanth A on 20/12/26.
//

import SwiftUI

@main
struct testApp: App {

    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView(container: container)
        }
    }
}
