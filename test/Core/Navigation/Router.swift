//
//  Router.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import SwiftUI

@Observable
final class Router {

    var path = NavigationPath()

    func push(_ route: some Hashable) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path = NavigationPath()
    }
}
