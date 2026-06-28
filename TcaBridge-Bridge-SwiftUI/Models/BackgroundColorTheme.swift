//
//  BackgroundColorTheme.swift
//  TcaBridge-Bridge-SwiftUI
//
//  Created by Gomserker on 2026/06/28.
//

import SwiftUI

struct ThemeColor: Equatable {
    let red: Double
    let green: Double
    let blue: Double

    var swiftUIColor: Color {
        Color(red: red, green: green, blue: blue)
    }
}

struct BackgroundColorTheme: Identifiable, Equatable {
    let id: UUID
    let name: String
    let picsumImageID: Int
    let background: ThemeColor
    let gradient: [ThemeColor]

    var picsumImageURL: URL {
        URL(string: "https://picsum.photos/id/\(picsumImageID)/200/200")!
    }
}

enum ColorPalette {
    static let themes: [BackgroundColorTheme] = [
        BackgroundColorTheme(
            id: UUID(uuidString: "A1000001-0000-0000-0000-000000000001")!,
            name: "青",
            picsumImageID: 10,
            background: ThemeColor(red: 0.85, green: 0.92, blue: 1.0),
            gradient: [
                ThemeColor(red: 0.2, green: 0.4, blue: 0.9),
                ThemeColor(red: 0.5, green: 0.75, blue: 1.0)
            ]
        ),
        BackgroundColorTheme(
            id: UUID(uuidString: "A1000002-0000-0000-0000-000000000002")!,
            name: "ピンク",
            picsumImageID: 64,
            background: ThemeColor(red: 1.0, green: 0.9, blue: 0.95),
            gradient: [
                ThemeColor(red: 1.0, green: 0.4, blue: 0.6),
                ThemeColor(red: 0.85, green: 0.6, blue: 0.9)
            ]
        ),
        BackgroundColorTheme(
            id: UUID(uuidString: "A1000003-0000-0000-0000-000000000003")!,
            name: "緑",
            picsumImageID: 42,
            background: ThemeColor(red: 0.9, green: 0.98, blue: 0.92),
            gradient: [
                ThemeColor(red: 0.4, green: 0.85, blue: 0.65),
                ThemeColor(red: 0.15, green: 0.55, blue: 0.35)
            ]
        ),
        BackgroundColorTheme(
            id: UUID(uuidString: "A1000004-0000-0000-0000-000000000004")!,
            name: "黄",
            picsumImageID: 82,
            background: ThemeColor(red: 1.0, green: 0.98, blue: 0.85),
            gradient: [
                ThemeColor(red: 1.0, green: 0.75, blue: 0.2),
                ThemeColor(red: 0.9, green: 0.7, blue: 0.1)
            ]
        )
    ]
}
