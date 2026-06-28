//
//  MiddleSectionView.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

// MARK: - View

// TODO: TCA導入時 — store.state / store.send に置き換え
struct MiddleSectionView: View {
    @ObservedObject var viewModel: MiddleSectionViewModel

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.availableThemes) { theme in
                    GradientColorButton(
                        theme: theme,
                        isSelected: viewModel.state.selectedThemeID == theme.id
                    ) {
                        viewModel.send(.colorTapped(theme))
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
    }
}

#Preview {
    MiddleSectionView(viewModel: MiddleSectionViewModel(contentViewModel: ContentViewModel()))
}
