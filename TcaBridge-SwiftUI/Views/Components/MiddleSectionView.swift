//
//  MiddleSectionView.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

struct MiddleSectionView: View {
    @ObservedObject var viewModel: MiddleSectionViewModel

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.availableThemes) { theme in
                    GradientColorButton(
                        theme: theme,
                        isSelected: viewModel.selectedThemeID == theme.id
                    ) {
                        viewModel.selectColor(theme)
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
