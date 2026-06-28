//
//  ImageDataLoader.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import Foundation
import UIKit

enum ImageLoadError: Error, Equatable {
    case invalidResponse

    var message: String {
        switch self {
        case .invalidResponse:
            return "画像を読み込めませんでした"
        }
    }
}

// TODO: TCA導入時 — @Dependency(\.imageDataClient) へ置き換え
protocol ImageDataLoading: Sendable {
    func load(from url: URL) async throws -> Data
}

struct URLSessionImageDataLoader: ImageDataLoading {
    func load(from url: URL) async throws -> Data {
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw ImageLoadError.invalidResponse
        }
        return data
    }
}

struct PreviewImageDataLoader: ImageDataLoading {
    func load(from url: URL) async throws -> Data {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 200, height: 200))
        let image = renderer.image { context in
            UIColor.systemBlue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 200, height: 200))
        }
        guard let data = image.pngData() else {
            throw ImageLoadError.invalidResponse
        }
        return data
    }
}
