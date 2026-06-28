//
//  PicsumImageService.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import UIKit

struct PicsumImageService: ImageServiceProtocol {
    func fetchImage(id: Int) async throws -> UIImage {
        let url = URL(string: "https://picsum.photos/id/\(id)/200/200")!
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode),
              let image = UIImage(data: data) else {
            throw ImageServiceError.invalidResponse
        }
        return image
    }
}

struct PreviewImageService: ImageServiceProtocol {
    func fetchImage(id: Int) async throws -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: 200, height: 200))
        return renderer.image { context in
            UIColor.systemBlue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 200, height: 200))
        }
    }
}
