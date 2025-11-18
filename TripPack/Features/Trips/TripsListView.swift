//
//  TripsListView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct TripsListView: View {
    var trips = MockData.savedTrips
    var body: some View {
        List {
            ForEach(trips) { t in
                HStack {
                    Image(systemName: t.icon).frame(width: 28)
                    VStack(alignment: .leading) {
                        Text(t.name).font(.headline)
                        Text(t.subtitle).foregroundStyle(PS.subtle).font(.subheadline)
                    }
                    Spacer()
                    Image(systemName: "pencil")
                }
                .padding(.vertical, 8)
            }
        }
        .navigationTitle("Your Saved Trips")
    }
}
