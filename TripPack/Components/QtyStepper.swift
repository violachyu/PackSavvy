//
//  QtyStepper.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct QtyStepper: View {
    @Binding var value: Int
    var body: some View {
        HStack(spacing: 0) {
            Button { value = max(0, value - 1) } label: {
                Image(systemName: "minus")
                    .frame(width: 34, height: 30)
            }
            Divider().frame(height: 24)
            Text("\(value)").frame(width: 36)
            Divider().frame(height: 24)
            Button { value += 1 } label: {
                Image(systemName: "plus")
                    .frame(width: 34, height: 30)
            }
        }
        .background(PS.card)
        .cornerRadius(10)
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(.separator, lineWidth: 1))
    }
}
