//
//  Logger.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import Foundation
import os

extension Logger {
    
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.example.test"
    static let network = Logger(subsystem: subsystem, category: "network")
    static let app = Logger(subsystem: subsystem, category: "app")
}
