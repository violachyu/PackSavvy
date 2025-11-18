//
//  SectionHeader.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct SectionHeader: View {
    var title: String
    var trailing: AnyView? = nil
    var body: some View {
        HStack {
            Text(title).font(PS.F.h3)
            Spacer()
            trailing
        }
        .padding(.horizontal, PS.l)
        .padding(.top, PS.xl)
    }
}
