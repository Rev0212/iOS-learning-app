//
//  ImageViewModel.swift
//  test
//
//  Created by Revanth A on 29/12/26.
//



import SwiftUI
import Observation

@MainActor
@Observable
final class ImageViewModel {

    private(set) var state: UIState<UIImage> = .loading

    private let imageService: ImageService

    init(imageService: ImageService) {
        self.imageService = imageService
    }

    func loadImage(_ url: String) async {
        state = .loading

        do {
            let image = try await imageService.loadImage(url)

            try Task.checkCancellation()

            state = .success(data: image)

        } catch {
            if Task.isCancelled {
                return
            }

            state = .error(error.localizedDescription)
        }
    }
}
