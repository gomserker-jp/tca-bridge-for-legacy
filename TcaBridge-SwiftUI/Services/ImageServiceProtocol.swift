//
//  ImageServiceProtocol.swift
//  TcaBridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import UIKit

enum ImageServiceError: Error {
    case invalidResponse
}

protocol ImageServiceProtocol {
    func fetchImage(id: Int) async throws -> UIImage
}
