//
//  CustomPackingListView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import SwiftUI

struct CustomizePackingListView: View {
    @EnvironmentObject var nav: AppNav
    @State private var items: [PackingListItem] = MockData.essentials

    var body: some View {
        List {
            // Container Photos
            Section {
                HStack(spacing: PS.l) {
                    PhotoCard(title: "Suitcase") { nav.go(.managePhotos(itemTitle: "Suitcase")) }
                    PhotoCard(title: "Carry-On") { nav.go(.managePhotos(itemTitle: "Carry-On")) }
                }.listRowSeparator(.hidden)
            } header: {
                Text("Container Photos")
            }

            // Essentials
            Section {
                ForEach($items) { $item in
                    HStack(spacing: PS.m) {
                        Button {
                            item.isChecked.toggle()
                        } label: {
                            Image(systemName: item.isChecked ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(item.isChecked ? Color.accentColor : Color.secondary)
                        }
                        Text(item.title)
                        Spacer()
                        QtyStepper(value: $item.qty).frame(width: 130)
                        Button { nav.go(.capturePhoto(itemTitle: item.title)) } label: {
                            Image(systemName: "camera")
                        }
                    }
                }
                .onDelete { indexSet in items.remove(atOffsets: indexSet) }
                Button {
                    items.append(.init(title: "Custom Item"))
                } label: {
                    Label("Add Item", systemImage: "plus.circle")
                }
            } header: {
                HStack {
                    Text("Essentials")
                    Spacer()
                    Image(systemName: "chevron.down")
                }
            }

            Section {
                PSButton(title: "Save List") {}
                PSButton(title: "Proceed to Scanning", style: .secondary) { nav.go(.lastMinute) }
            }.listRowInsets(EdgeInsets())
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Customize Packing")
    }
}
