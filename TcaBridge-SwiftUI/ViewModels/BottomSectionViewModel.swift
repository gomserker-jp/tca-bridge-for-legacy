//
//  BottomSectionViewModel.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import SwiftUI

@MainActor
final class BottomSectionViewModel: ObservableObject {
    @Published private(set) var backgroundColor: Color = .clear
    @Published private(set) var colorName: String = ""

    private let contentViewModel: ContentViewModel
    private var cancellables = Set<AnyCancellable>()

    init(contentViewModel: ContentViewModel) {
        self.contentViewModel = contentViewModel
        bindTheme()
    }

    private func bindTheme() {
        contentViewModel.$selectedTheme
            .sink { [weak self] theme in
                self?.backgroundColor = theme.background.swiftUIColor
                self?.colorName = theme.name
            }
            .store(in: &cancellables)
    }
}
