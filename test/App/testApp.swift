//
//  testApp.swift
//  test
//
//  Created by Revanth A on 20/12/26.
//

import SwiftUI
import NetworkInspector

@main
struct TestApp: App {
    
    private let container = AppContainer()
    
    init() {
        LeapInspector.enable()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView(container: container)
                .onAppear {
                    LeapInspector.enableFloatingButton()
                }
        }
        
    }
}
