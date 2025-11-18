//
//  CapturePhotoView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct CapturePhotoView: View {
    @EnvironmentObject var nav: AppNav
    var itemTitle: String
    var body: some View {
        VStack {
            Text("Capture photo for:").font(PS.F.h3)
            Text(itemTitle).font(PS.F.h2)
            Spacer()
            ZStack {
                RoundedRectangle(cornerRadius: PS.r).fill(PS.card)
                Image(systemName: "camera.viewfinder").font(.system(size: 80))
            }
            .frame(height: 380)
            Spacer()
            PSButton(title: "Shutter", systemImage: "circle.dashed") { /* stub */ }
                .padding(.horizontal, PS.xl)
                .padding(.bottom, PS.xl)
        }
        .padding(.top, PS.xl)
        .navigationTitle("PACKSAVVY")
    }
}
