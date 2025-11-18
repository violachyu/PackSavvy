//
//  PackingOverviewView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct PackingOverviewView: View {
    @EnvironmentObject var nav: AppNav
    let days = [
        ("Feb 21","5°C","cloud.sun"),
        ("Feb 22","8°C","cloud.rain"),
        ("Feb 23","2°C","cloud.snow")
    ]

    let outfitIcons = ["figure.coat","figure.walk","umbrella","figure.cooldown"]

    var body: some View {
        ScrollView {
            VStack(spacing: PS.xl) {
                VStack(spacing: PS.m) {
                    Text("European Escape").font(PS.F.h2)
                    Text("Paris, France  •  Feb 21–Feb 28").foregroundStyle(PS.subtle)
                }

                // Weather Outlook carousel
                SectionHeader(title: "Weather Outlook")
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: PS.l) {
                        ForEach(days, id:\.0) { d in
                            Card {
                                Text(d.0).font(.subheadline)
                                Image(systemName: d.2).font(.title2)
                                Text(d.1).font(.headline)
                            }.frame(width: 120)
                        }
                        Button { /* next */ } label: {
                            Image(systemName: "chevron.right.circle").font(.title2)
                        }.padding(.trailing, PS.l)
                    }.padding(.horizontal, PS.l)
                }

                // Local Outfit Inspiration
                SectionHeader(title: "Local Outfit Inspiration")
                LazyVGrid(columns: [.init(.flexible()), .init(.flexible()), .init(.flexible()), .init(.flexible())], spacing: PS.l) {
                    ForEach(outfitIcons, id:\.self) { s in
                        Card(padding: PS.m) { Image(systemName: s).frame(height: 50) }
                    }
                }.padding(.horizontal, PS.l)

                // Suggested packing (collapsed look)
                SectionHeader(title: "Suggested Packing")
                VStack(spacing: PS.m) {
                    PackingGroupRow(title: "Clothes (7 days)")
                    PackingGroupRow(title: "Essentials")
                }
                .padding(.horizontal, PS.l)

                PSButton(title: "Confirm & Pack", systemImage: "checkmark") {
                    nav.go(.customizePacking)
                }
                .padding(.horizontal, PS.l)
                .padding(.bottom, PS.xl)
            }
        }
        .navigationTitle("PACKING LIST")
        .background(PS.bg)
    }
}

private struct PackingGroupRow: View {
    var title: String
    var body: some View {
        Card {
            HStack {
                Text(title).font(.headline)
                Spacer()
                Image(systemName: "chevron.right")
            }
        }
    }
}
