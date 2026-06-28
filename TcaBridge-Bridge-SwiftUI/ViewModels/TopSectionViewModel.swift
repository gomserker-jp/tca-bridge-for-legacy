//
//  TopSectionViewModel.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Combine
import SwiftUI

@MainActor
final class TopSectionViewModel: FeatureStore<
    TopSectionViewModel.State,
    TopSectionViewModel.Action,
    TopSectionViewModel.FeatureReducer
> {

    // MARK: - State

    // TODO: TCA導入時 — AppFeature.State.top へ移動
    struct State: Equatable {
        var backgroundColor: Color = .clear
        var imageContent: ImageContent = .empty
    }

    enum ImageContent: Equatable {
        case empty
        case loading
        case loaded(Data)
        case error(String)
    }

    // MARK: - Action

    enum Action: Equatable {
        case themeChanged(BackgroundColorTheme)
        case imageResponse(Result<Data, ImageLoadError>)
    }

    // MARK: - Reducer

    // TODO: TCA導入時 — @Reducer struct TopSectionFeature へ移動
    struct FeatureReducer: Reducer {
        func reduce(into state: inout State, action: Action) {
            switch action {
            case .themeChanged(let theme):
                state.backgroundColor = theme.background.swiftUIColor
                state.imageContent = .loading

            case .imageResponse(.success(let data)):
                state.imageContent = .loaded(data)

            case .imageResponse(.failure(let error)):
                state.imageContent = .error(error.message)
            }
        }
    }

    // MARK: - ViewModel（MVVMシェル）

    private let imageLoader: ImageDataLoading
    private var loadTask: Task<Void, Never>?

    // MARK: - Combineブリッジ（TCA導入時に削除）

    private var parentCancellable: AnyCancellable?

    init(
        contentViewModel: ContentViewModel,
        imageLoader: ImageDataLoading = URLSessionImageDataLoader()
    ) {
        self.imageLoader = imageLoader
        super.init(initialState: State(), reducer: FeatureReducer())
        bindParent(contentViewModel)
    }

    // TODO: TCA導入時 — loadTask のキャンセルは Effect.CancelID に置き換え
    override func performEffects(for action: Action) {
        guard case .themeChanged(let theme) = action else { return }
        loadImage(from: theme.picsumImageURL)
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

    private func loadImage(from url: URL) {
        loadTask?.cancel()
        loadTask = Task { [weak self] in
            guard let self else { return }
            do {
                let data = try await imageLoader.load(from: url)
                guard !Task.isCancelled else { return }
                send(.imageResponse(.success(data)))
            } catch let error as ImageLoadError {
                guard !Task.isCancelled else { return }
                send(.imageResponse(.failure(error)))
            } catch {
                guard !Task.isCancelled else { return }
                send(.imageResponse(.failure(.invalidResponse)))
            }
        }
    }
}
