//
//  TopSectionView.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

struct TopSectionView: View {
    @ObservedObject var viewModel: TopSectionViewModel

    var body: some View {
        ZStack {
            viewModel.backgroundColor
                .ignoresSafeArea(edges: .horizontal)

            Group {
                if viewModel.isLoadingImage {
                    ProgressView()
                        .frame(width: 200, height: 200)
                } else if let image = viewModel.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else if let error = viewModel.imageLoadError {
                    VStack(spacing: 8) {
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        Text(error)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(width: 200, height: 200)
                } else {
                    Color.clear
                        .frame(width: 200, height: 200)
                }
            }
        }
        .frame(height: 260)
    }
}

#Preview {
    let contentVM = ContentViewModel()
    TopSectionView(
        viewModel: TopSectionViewModel(
            contentViewModel: contentVM,
            imageService: PreviewImageService()
        )
    )
}
