//
//  BottomSectionView.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

// MARK: - View

// TODO: TCA導入時 — store.state / store.send に置き換え
struct BottomSectionView: View {
    @ObservedObject var viewModel: BottomSectionViewModel

    var body: some View {
        ZStack {
            viewModel.state.backgroundColor
                .ignoresSafeArea(edges: .horizontal)

            HStack(spacing: 16) {
                Circle()
                    .fill(viewModel.state.backgroundColor)
                    .frame(width: 40, height: 40)
                    .overlay {
                        Circle()
                            .strokeBorder(Color.primary.opacity(0.3), lineWidth: 1)
                    }

                Text(viewModel.state.colorName)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
            }
        }
        .frame(height: 120)
    }
}

#Preview {
    BottomSectionView(viewModel: BottomSectionViewModel(contentViewModel: ContentViewModel()))
}
