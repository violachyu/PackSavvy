//
//  SplashView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct SplashView: View {
    @EnvironmentObject var nav: AppNav
    var body: some View {
        VStack(spacing: PS.l) {
            Spacer()
            Image(systemName: "backpack").font(.system(size: 80, weight: .regular))
            Text("PACKSAVVY").font(PS.F.h2)
            Text("Your Smart Packing Companion").foregroundStyle(PS.subtle)
            Spacer()
            PSButton(title: "Get Started") { nav.go(.login) }
                .padding(.horizontal, PS.xl)
                .padding(.bottom, PS.xl)
        }
        .background(PS.bg.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
}
