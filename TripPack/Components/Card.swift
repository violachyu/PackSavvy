//
//  Card.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct Card<Content: View>: View {
    var padding: CGFloat = PS.l
    @ViewBuilder var content: () -> Content
    var body: some View {
        VStack(alignment: .leading, spacing: PS.m, content: content)
            .padding(padding)
            .background(PS.card)
            .cornerRadius(PS.r)
    }
}
