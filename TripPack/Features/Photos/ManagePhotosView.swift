//
//  ManagePhotosView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct ManagePhotosView: View {
    var itemTitle: String
    var body: some View {
        VStack(spacing: PS.l) {
            Text("Manage Photos – \(itemTitle)").font(PS.F.h2)
            HStack(spacing: PS.l) {
                photoSlot
                photoSlot
                photoSlot
            }
            Spacer()
            PSButton(title: "Done") { }
                .padding(.horizontal, PS.xl)
                .padding(.bottom, PS.xl)
        }
        .padding(.top, PS.xl)
        .background(PS.bg)
    }
    private var photoSlot: some View {
        VStack {
            Image(systemName: "plus").font(.title2)
            Text("Add Photo").font(PS.F.caption)
        }
        .frame(width: 100, height: 120)
        .background(PS.card)
        .cornerRadius(PS.r)
    }
}
