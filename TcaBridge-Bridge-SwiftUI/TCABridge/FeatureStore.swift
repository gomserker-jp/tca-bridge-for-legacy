//
//  FeatureStore.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import Foundation

// MARK: - FeatureStore

// MVVMシェル共通の send：reduce → performEffects
// TODO: TCA導入時 — ComposableArchitecture の Store に置き換え
@MainActor
class FeatureStore<State, Action, R: Reducer>: ObservableObject
where R.State == State, R.Action == Action {

    @Published private(set) var state: State
    private let reducer: R

    init(initialState: State, reducer: R) {
        state = initialState
        self.reducer = reducer
    }

    func send(_ action: Action) {
        reducer.reduce(into: &state, action: action)
        performEffects(for: action)
    }

    // TODO: TCA導入時 — オーバーライドした処理を Reducer の return .run { } へ引き上げる
    func performEffects(for action: Action) {}
}
