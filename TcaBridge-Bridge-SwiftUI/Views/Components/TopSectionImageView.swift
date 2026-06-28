//
//  TopSectionImageView.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

struct TopSectionImageView: View {
    let content: TopSectionViewModel.ImageContent

    var body: some View {
        Group {
            switch content {
            case .empty:
                Color.clear
                    .frame(width: 200, height: 200)

            case .loading:
                ProgressView()
                    .frame(width: 200, height: 200)

            case .loaded(let data):
                if let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 200)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                } else {
                    placeholderError
                }

            case .error(let message):
                VStack(spacing: 8) {
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text(message)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .frame(width: 200, height: 200)
            }
        }
    }

    private var placeholderError: some View {
        VStack(spacing: 8) {
            Image(systemName: "photo")
                .font(.largeTitle)
                .foregroundStyle(.secondary)
            Text("画像を読み込めませんでした")
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(width: 200, height: 200)
    }
}
