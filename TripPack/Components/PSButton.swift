//
//  PSButton.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct PSButton: View {
    var title: String
    var systemImage: String? = nil
    var style: Style = .primary
    var action: () -> Void

    enum Style { case primary, secondary }

    var body: some View {
        Button(action: action) {
            HStack(spacing: PS.m) {
                if let s = systemImage { Image(systemName: s).font(.headline) }
                Text(title).font(.headline)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(style == .primary ? Color.accentColor : PS.card)
            .foregroundStyle(style == .primary ? Color.white : .primary)
            .cornerRadius(PS.r)
        }
        .buttonStyle(.plain)
    }
}
