//
//  TopSectionViewModel.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import SwiftUI
import UIKit

@MainActor
final class TopSectionViewModel: ObservableObject {
    @Published private(set) var backgroundColor: Color = .clear
    @Published private(set) var image: UIImage?
    @Published private(set) var isLoadingImage = false
    @Published private(set) var imageLoadError: String?

    private let contentViewModel: ContentViewModel
    private let imageService: ImageServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    private var loadTask: Task<Void, Never>?

    init(
        contentViewModel: ContentViewModel,
        imageService: ImageServiceProtocol = PicsumImageService()
    ) {
        self.contentViewModel = contentViewModel
        self.imageService = imageService
        bindTheme()
    }

    deinit {
        loadTask?.cancel()
    }

    private func bindTheme() {
        contentViewModel.$selectedTheme
            .sink { [weak self] theme in
                self?.backgroundColor = theme.background.swiftUIColor
                self?.loadImage(id: theme.picsumImageID)
            }
            .store(in: &cancellables)
    }

    private func loadImage(id: Int) {
        loadTask?.cancel()
        loadTask = Task { [weak self] in
            guard let self else { return }
            isLoadingImage = true
            imageLoadError = nil
            do {
                let fetched = try await imageService.fetchImage(id: id)
                guard !Task.isCancelled else { return }
                image = fetched
            } catch {
                guard !Task.isCancelled else { return }
                imageLoadError = error.localizedDescription
            }
            isLoadingImage = false
        }
    }
}
