//
//  ContentViewModel.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Foundation

@MainActor
final class ContentViewModel: FeatureStore<
    ContentViewModel.State,
    ContentViewModel.Action,
    ContentViewModel.FeatureReducer
> {

    // MARK: - State

    // 親Store：selectedTheme の単一の真実の源
    // TODO: TCA導入時 — AppFeature.State.content へ移動
    struct State: Equatable {
        var selectedTheme: BackgroundColorTheme
        let availableThemes: [BackgroundColorTheme]
    }

    // MARK: - Action

    enum Action: Equatable {
        case selectTheme(BackgroundColorTheme)
    }

    // MARK: - Reducer

    // TODO: TCA導入時 — @Reducer struct ContentFeature へ移動（本体はコピペ可能）
    struct FeatureReducer: Reducer {
        func reduce(into state: inout State, action: Action) {
            switch action {
            case .selectTheme(let theme):
                guard theme != state.selectedTheme else { return }
                state.selectedTheme = theme
            }
        }
    }

    // MARK: - ViewModel（MVVMシェル）

    init(themes: [BackgroundColorTheme] = ColorPalette.themes) {
        super.init(
            initialState: State(selectedTheme: themes[0], availableThemes: themes),
            reducer: FeatureReducer()
        )
    }
}
