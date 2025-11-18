//
//  HomeView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct HomeView: View {
    @EnvironmentObject var nav: AppNav
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PS.xl) {
                VStack(alignment: .leading, spacing: PS.s) {
                    Text("Hello, Traveler!").font(PS.F.h1)
                    Text("Ready for your next adventure?").foregroundStyle(PS.subtle)
                }
                .padding(.horizontal, PS.xl)

                PSButton(title: "Plan a New Trip", systemImage: "suitcase") { nav.go(.newTrip) }
                    .padding(.horizontal, PS.xl)

                VStack(spacing: PS.m) {
                    HStack {
                        Text("My Trips").font(PS.F.h3)
                        Spacer()
                        Button("See all") { nav.go(.tripsList) }
                    }.padding(.horizontal, PS.xl)

                    ForEach(MockData.savedTrips.prefix(2)) { t in
                        Card {
                            HStack(spacing: PS.l) {
                                Image(systemName: t.icon).font(.title2)
                                VStack(alignment: .leading) {
                                    Text(t.name).font(.headline)
                                    Text(t.subtitle).foregroundStyle(PS.subtle).font(.subheadline)
                                }
                                Spacer()
                                Image(systemName: "chevron.right").foregroundStyle(PS.subtle)
                            }
                        }
                        .padding(.horizontal, PS.xl)
                    }
                }
            }
            .padding(.vertical, PS.l)
        }
        .background(PS.bg)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button { /* open menu */ } label: { Image(systemName: "line.3.horizontal") }
            }
        }
    }
}
