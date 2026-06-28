//
//  Reducer.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Foundation

// MARK: - Reducer

// 同期の状態遷移のみ。副作用は FeatureStore.performEffects で処理する
// TODO: TCA導入時 — reduce 本体を @Reducer に移動し、副作用は return .run { } へ引き上げる
protocol Reducer<State, Action> {
    associatedtype State
    associatedtype Action

    func reduce(into state: inout State, action: Action)
}
