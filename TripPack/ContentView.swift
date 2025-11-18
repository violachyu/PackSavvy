//
//  ContentView.swift
//  TripPack
//
//  Created by Wenxuan Yu on 10/25/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var nav = AppNav()

    var body: some View {
        NavigationStack(path: $nav.path) {
            SplashView()
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .login: LoginView()
                    case .home: HomeView()
                    case .newTrip: NewTripView()
                    case .packingOverview: PackingOverviewView()
                    case .customizePacking: CustomizePackingListView()
                    case .capturePhoto(let title): CapturePhotoView(itemTitle: title)
                    case .managePhotos(let title): ManagePhotosView(itemTitle: title)
                    case .lastMinute: LastMinuteChecklistView()
                    case .tripsList: TripsListView()
                    }
                }
        }
        .environmentObject(nav)
        .tint(.black) // match monochrome UI
    }
}
