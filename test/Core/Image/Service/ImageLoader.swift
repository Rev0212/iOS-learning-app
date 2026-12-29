//
//  ImageLoader.swift
//  test
//
//  Created by Revanth A on 29/12/26.
//


import Foundation
import UIKit

actor ImageLoader {
        
    private var map: [URL : Task<UIImage,Error>] = [:]
    
    func download(_ url: URL) async throws -> UIImage {
        if let task = map[url] {
            return try await task.value
        }
        
        let task = Task<UIImage, Error> {
            try Task.checkCancellation()
            let (data, response) =
            try await URLSession.shared.data(from: url)
            
            guard let image = UIImage(data: data) else {
                throw URLError(.cannotDecodeContentData)
            }
            
            return image
        }
            
    
        map[url] = task
        
        do {
            let data = try await task.value
        
            map[url] = nil
            
            return data
            
        } catch {
            map[url] = nil
            throw error
        }
    }
       
}
