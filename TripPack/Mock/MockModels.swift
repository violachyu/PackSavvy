//
//  MockModels.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
import Foundation

struct TripLite: Identifiable, Equatable {
    let id = UUID()
    var name: String
    var subtitle: String
    var icon: String
}

struct PackingListItem: Identifiable, Equatable {
    let id = UUID()
    var title: String
    var qty: Int = 1
    var isChecked: Bool = false
    var hasPhoto: Bool = false
    var category: String = "Essentials"
}

enum MockData {
    static let savedTrips: [TripLite] = [
        .init(name: "European Escape", subtitle: "Upcoming: Sept 20–27", icon: "airplane"),
        .init(name: "Hiking Trip – Rockies", subtitle: "Completed: Jul 2023", icon: "mountain.2"),
        .init(name: "Beach Getaway", subtitle: "Upcoming: May 2024", icon: "sun.max"),
        .init(name: "Road Trip USA", subtitle: "Completed: Oct 2023", icon: "car")
    ]

    static let essentials: [PackingListItem] = [
        .init(title: "Sweater", qty: 1),
        .init(title: "Passport", hasPhoto: true),
        .init(title: "Travel Adapter"),
        .init(title: "Universal Charger"),
        .init(title: "Shampoo & Conditioner"),
        .init(title: "Toothbrush & Paste")
    ]
}
