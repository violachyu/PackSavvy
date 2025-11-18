//
//  LoginView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @EnvironmentObject var nav: AppNav
    @State private var email = ""
    @State private var password = ""
    var body: some View {
        ScrollView {
            VStack(spacing: PS.xl) {
                Image(systemName: "backpack").font(.system(size: 60))
                Text("Welcome back!").font(PS.F.h2)

                VStack(spacing: PS.l) {
                    PSTextField(title: "Email", text: $email, icon: "envelope")
                    PSTextField(title: "Password", text: $password, icon: "lock", isSecure: true)
                    PSButton(title: "Log In") { nav.go(.home) }
                    Text("OR").foregroundStyle(PS.subtle)
                    HStack(spacing: PS.l) {
                        PSButton(title: "Continue with Google", systemImage: "g.circle", style: .secondary) {}
                        PSButton(title: "Continue with Apple", systemImage: "apple.logo", style: .secondary) {}
                    }
                }
                .padding(.horizontal, PS.xl)
            }
            .padding(.top, 60)
        }
        .background(PS.bg.ignoresSafeArea())
        .navigationTitle("PACKSAVVY")
        .navigationBarTitleDisplayMode(.inline)
    }
}
