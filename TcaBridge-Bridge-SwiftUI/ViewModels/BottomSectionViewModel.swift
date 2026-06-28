//
//  BottomSectionViewModel.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import SwiftUI

@MainActor
final class BottomSectionViewModel: FeatureStore<
    BottomSectionViewModel.State,
    BottomSectionViewModel.Action,
    BottomSectionViewModel.FeatureReducer
> {

    // MARK: - State

    // TODO: TCA導入時 — AppFeature.State.bottom へ移動
    struct State: Equatable {
        var backgroundColor: Color = .clear
        var colorName: String = ""
    }

    // MARK: - Action

    enum Action: Equatable {
        case themeChanged(BackgroundColorTheme)
    }

    // MARK: - Reducer

    // TODO: TCA導入時 — @Reducer struct BottomSectionFeature へ移動
    struct FeatureReducer: Reducer {
        func reduce(into state: inout State, action: Action) {
            switch action {
            case .themeChanged(let theme):
                state.backgroundColor = theme.background.swiftUIColor
                state.colorName = theme.name
            }
        }
    }

    // MARK: - ViewModel（MVVMシェル）

    // MARK: - Combineブリッジ（TCA導入時に削除）

    private var parentCancellable: AnyCancellable?

    init(contentViewModel: ContentViewModel) {
        super.init(initialState: State(), reducer: FeatureReducer())
        bindParent(contentViewModel)
    }

    private func bindParent(_ parent: ContentViewModel) {
        send(.themeChanged(parent.state.selectedTheme))
        parentCancellable = parent.$state
            .map(\.selectedTheme)
            .dropFirst()
            .removeDuplicates()
            .sink { [weak self] theme in
                self?.send(.themeChanged(theme))
            }
    }
}
