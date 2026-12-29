//
//  ImageService.swift
//  test
//
//  Created by Revanth A on 29/12/26.
//

import Foundation
import UIKit


@Observable
final class ImageService {

    let cache: LRUCache
    let imgLoader: ImageLoader
    init(cache: LRUCache, imgLoader: ImageLoader) {
        self.cache = cache
        self.imgLoader = imgLoader
    }
    
   
    
    func loadImage(_ urlString: String) async throws -> UIImage {
        guard let image = await cache.get(urlString) else {
            guard let url = URL(string: urlString) else {
                throw URLError(.badURL)
            }
            
            let res = try await imgLoader.download(url)
            await cache.put(urlString, res)
            return res        }
        
        return image
    }
}
