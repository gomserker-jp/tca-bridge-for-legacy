//
//  MiddleSectionViewModel.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import Foundation

@MainActor
final class MiddleSectionViewModel: ObservableObject {
    @Published private(set) var selectedThemeID: UUID

    var availableThemes: [BackgroundColorTheme] {
        contentViewModel.availableThemes
    }

    private let contentViewModel: ContentViewModel
    private var cancellables = Set<AnyCancellable>()

    init(contentViewModel: ContentViewModel) {
        self.contentViewModel = contentViewModel
        self.selectedThemeID = contentViewModel.selectedTheme.id
        bindSelection()
    }

    private func bindSelection() {
        contentViewModel.$selectedTheme
            .map(\.id)
            .assign(to: &$selectedThemeID)
    }

    func selectColor(_ theme: BackgroundColorTheme) {
        contentViewModel.selectTheme(theme)
    }
}
