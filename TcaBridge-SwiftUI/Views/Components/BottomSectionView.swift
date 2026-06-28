//
//  BottomSectionView.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

struct BottomSectionView: View {
    @ObservedObject var viewModel: BottomSectionViewModel

    var body: some View {
        ZStack {
            viewModel.backgroundColor
                .ignoresSafeArea(edges: .horizontal)

            HStack(spacing: 16) {
                Circle()
                    .fill(viewModel.backgroundColor)
                    .frame(width: 40, height: 40)
                    .overlay {
                        Circle()
                            .strokeBorder(Color.primary.opacity(0.3), lineWidth: 1)
                    }

                Text(viewModel.colorName)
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
