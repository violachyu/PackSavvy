//
//  PhotoCard.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct PhotoCard: View {
    var title: String
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(spacing: PS.s) {
                Image(systemName: "plus.app")
                    .font(.largeTitle)
                Text(title).font(PS.F.caption)
            }
            .frame(maxWidth: .infinity, minHeight: 110)
            .padding()
            .background(PS.card)
            .cornerRadius(PS.r)
        }.buttonStyle(.plain)
    }
}
