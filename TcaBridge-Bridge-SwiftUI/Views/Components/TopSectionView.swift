//
//  TopSectionView.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

// MARK: - View

// TODO: TCA導入時 — store.state / store.send に置き換え
struct TopSectionView: View {
    @ObservedObject var viewModel: TopSectionViewModel

    var body: some View {
        ZStack {
            viewModel.state.backgroundColor
                .ignoresSafeArea(edges: .horizontal)

            TopSectionImageView(content: viewModel.state.imageContent)
        }
        .frame(height: 260)
    }
}

#Preview {
    let contentVM = ContentViewModel()
    TopSectionView(
        viewModel: TopSectionViewModel(
            contentViewModel: contentVM,
            imageLoader: PreviewImageDataLoader()
        )
    )
}
