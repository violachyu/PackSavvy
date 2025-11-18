//
//  NewTripView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct NewTripView: View {
    @EnvironmentObject var nav: AppNav
    @State private var name = ""
    @State private var destination = ""
    @State private var start = Date()
    @State private var end = Calendar.current.date(byAdding: .day, value: 7, to: Date())!

    let tripTypes = ["Road Trip","Hiking","Flight","Beach","City Break","Camp"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PS.xl) {
                Text("Plan a New Trip").font(PS.F.h1).padding(.horizontal, PS.xl)

                VStack(spacing: PS.l) {
                    PSTextField(title: "Trip Name", text: $name, icon: "text.cursor")
                    PSTextField(title: "Destination", text: $destination, icon: "mappin.and.ellipse")
                    HStack {
                        DatePicker("Start Date", selection: $start, displayedComponents: .date)
                        DatePicker("End Date", selection: $end, in: start..., displayedComponents: .date)
                    }
                    .padding()
                    .background(PS.card)
                    .cornerRadius(PS.r)

                    Text("Trip Type(s)").font(PS.F.h3).frame(maxWidth: .infinity, alignment: .leading)
                    LazyVGrid(columns: Array(repeating: .init(.flexible(), spacing: PS.l), count: 3), spacing: PS.l) {
                        ForEach(tripTypes, id: \.self) { t in
                            Text(t)
                                .font(.subheadline)
                                .padding(.vertical, 10).frame(maxWidth: .infinity)
                                .background(PS.card)
                                .cornerRadius(12)
                        }
                    }

                    PSButton(title: "Generate Packing List", systemImage: "checklist") {
                        nav.go(.packingOverview)
                    }
                }
                .padding(.horizontal, PS.xl)
            }
        }
        .background(PS.bg)
    }
}
