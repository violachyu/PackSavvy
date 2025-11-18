//
//  AppRouter.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import Foundation
// Navigation/AppRouter.swift
import SwiftUI       // needed for NavigationPath
import Combine       // (sometimes required so ObservableObject/@Published resolve)

enum Route: Hashable {
    case login
    case home
    case newTrip
    case packingOverview
    case customizePacking
    case capturePhoto(itemTitle: String)
    case managePhotos(itemTitle: String)
    case lastMinute
    case tripsList
}

@MainActor
final class AppNav: ObservableObject {
    @Published var path: NavigationPath = NavigationPath()

    func go(_ r: Route) { path.append(r) }

    func resetToHome() {
        path = NavigationPath()
        path.append(Route.home)
    }
}
 
