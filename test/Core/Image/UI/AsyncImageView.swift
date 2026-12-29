//
//  AsyncImageView.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

import SwiftUI

struct AsyncImageView: View {
    
    let url: String
    
    @State private var viewModel: ImageViewModel
    
    init(url: String, imageService: ImageService) {
        self.url = url
        _viewModel = State(
            initialValue: ImageViewModel(imageService: imageService)
        )
    }
    
    var body: some View {
        Group {
            switch viewModel.state {
                
            case .loading:
                ProgressView()
                
            case .success(let image):
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                
            case .error(let message):
                VStack {
                    Image(systemName: "photo")
                    Text(message)
                        .font(.caption)
                }
            }
        }
        .frame(width: 64, height: 64)
        .clipped()
        .task(id: url) {
            await viewModel.loadImage(url)
        }
    }
}
