//
//  PSTextField.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct PSTextField: View {
    var title: String
    @Binding var text: String
    var icon: String? = nil
    var isSecure = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(PS.F.caption).foregroundStyle(PS.subtle)
            HStack {
                if let icon { Image(systemName: icon).foregroundStyle(PS.subtle) }
                if isSecure {
                    SecureField(title, text: $text)
                } else {
                    TextField(title, text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
            }
            .padding(12)
            .background(PS.card)
            .cornerRadius(PS.r)
        }
    }
}
