//
//  ContentView.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var contentViewModel: ContentViewModel
    @StateObject private var topViewModel: TopSectionViewModel
    @StateObject private var middleViewModel: MiddleSectionViewModel
    @StateObject private var bottomViewModel: BottomSectionViewModel

    init() {
        let contentVM = ContentViewModel()
        _contentViewModel = StateObject(wrappedValue: contentVM)
        _topViewModel = StateObject(wrappedValue: TopSectionViewModel(contentViewModel: contentVM))
        _middleViewModel = StateObject(wrappedValue: MiddleSectionViewModel(contentViewModel: contentVM))
        _bottomViewModel = StateObject(wrappedValue: BottomSectionViewModel(contentViewModel: contentVM))
    }

    var body: some View {
        VStack(spacing: 0) {
            TopSectionView(viewModel: topViewModel)
            MiddleSectionView(viewModel: middleViewModel)
            BottomSectionView(viewModel: bottomViewModel)
        }
    }
}

#Preview {
    ContentView()
}
