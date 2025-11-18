//
//  Theme.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

enum PS {
    // Color tokens (adapt light/dark automatically)
    static let bg      = Color(.systemGroupedBackground)
    static let card    = Color(.secondarySystemBackground)
    static let primary = Color.black
    static let accent  = Color(.label)          // use .tint for buttons
    static let subtle  = Color(.secondaryLabel)

    // Spacing
    static let s: CGFloat = 8
    static let m: CGFloat = 12
    static let l: CGFloat = 16
    static let xl: CGFloat = 24

    // Corner radius
    static let r: CGFloat = 14

    // Fonts (weights & sizes used in wires)
    struct F {
        static let h1 = Font.system(size: 34, weight: .bold)   // “Hello, Traveler!”
        static let h2 = Font.system(size: 22, weight: .semibold)
        static let h3 = Font.system(size: 17, weight: .semibold)
        static let body = Font.system(size: 16, weight: .regular)
        static let caption = Font.system(size: 12, weight: .regular)
    }
}

