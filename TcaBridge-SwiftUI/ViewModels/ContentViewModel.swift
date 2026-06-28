//
//  ContentViewModel.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine	
import Foundation

@MainActor
final class ContentViewModel: ObservableObject {
    @Published private(set) var selectedTheme: BackgroundColorTheme
    let availableThemes: [BackgroundColorTheme]

    init(themes: [BackgroundColorTheme] = ColorPalette.themes) {
        self.availableThemes = themes
        self.selectedTheme = themes[0]
    }

    func selectTheme(_ theme: BackgroundColorTheme) {
        guard theme != selectedTheme else { return }
        selectedTheme = theme
    }
}
