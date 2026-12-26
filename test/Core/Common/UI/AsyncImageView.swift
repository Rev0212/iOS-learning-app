//
//  AsyncImageView.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

import SwiftUI

struct AsyncImageView: View {
    let url: String
    
    var body: some View {
        
        AsyncImage(url: URL(string: url)) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFill()
            } else if phase.error != nil {
                Image(systemName: "photo")
            } else {
                ProgressView()
            }
        }
        .frame(width: 64, height: 64)
        .clipped()
    }
}
