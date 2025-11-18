//
//  LastMinuteChecklistView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct LastMinuteChecklistView: View {
    @EnvironmentObject var nav: AppNav
    @State private var remindDate = Date()
    @State private var sections: [(String, [String])] = [
        ("IMPORTANT ITEMS", ["Passport/ID","Phone & Charger","Wallet & Money","Keys"]),
        ("BEFORE YOU LEAVE HOME", ["Unplug electronics","Lock doors & windows"]),
        ("TRAVEL SMARTS", ["Check TSA liquid rules","Download boarding pass","Notify bank of travel"])
    ]
    @State private var checked = Set<String>()

    var body: some View {
        List {
            Section {
                DatePicker("Remind me on", selection: $remindDate)
            } header: {
                Text("Set Reminder")
            }

            ForEach(sections, id: \.0) { section in
                Section(section.0) {
                    ForEach(section.1, id: \.self) { item in
                        HStack {
                            Button {
                                if checked.contains(item) { checked.remove(item) } else { checked.insert(item) }
                            } label: {
                                Image(systemName: checked.contains(item) ? "checkmark.square" : "square")
                            }.buttonStyle(.plain)
                            Text(item)
                        }
                    }
                }
            }

            Section {
                PSButton(title: "Proceed to My Trips") { nav.go(.tripsList) }
            }.listRowInsets(EdgeInsets())
        }
        .navigationTitle("Last-Minute Checklist")
        .listStyle(.insetGrouped)
    }
}
