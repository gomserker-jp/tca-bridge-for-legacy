//
//  MiddleSectionViewModel.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import Foundation

@MainActor
final class MiddleSectionViewModel: FeatureStore<
    MiddleSectionViewModel.State,
    MiddleSectionViewModel.Action,
    MiddleSectionViewModel.FeatureReducer
> {

    // MARK: - State

    // TODO: TCA導入時 — AppFeature.State.middle へ移動
    struct State: Equatable {
        var selectedThemeID: UUID
    }

    // MARK: - Action

    enum Action: Equatable {
        case colorTapped(BackgroundColorTheme)
        case themeChanged(BackgroundColorTheme)
    }

    // MARK: - Reducer

    // TODO: TCA導入時 — @Reducer struct MiddleSectionFeature へ移動
    struct FeatureReducer: Reducer {
        func reduce(into state: inout State, action: Action) {
            switch action {
            case .colorTapped:
                break

            case .themeChanged(let theme):
                state.selectedThemeID = theme.id
            }
        }
    }

    // MARK: - ViewModel（MVVMシェル）

    private let contentViewModel: ContentViewModel

    // MARK: - Combineブリッジ（TCA導入時に削除）

    private var parentCancellable: AnyCancellable?

    var availableThemes: [BackgroundColorTheme] {
        contentViewModel.state.availableThemes
    }

    init(contentViewModel: ContentViewModel) {
        self.contentViewModel = contentViewModel
        super.init(
            initialState: State(selectedThemeID: contentViewModel.state.selectedTheme.id),
            reducer: FeatureReducer()
        )
        bindParent(contentViewModel)
    }

    override func performEffects(for action: Action) {
        guard case .colorTapped(let theme) = action else { return }
        contentViewModel.send(.selectTheme(theme))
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
