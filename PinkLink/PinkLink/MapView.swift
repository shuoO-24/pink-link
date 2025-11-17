//
//  MapView.swift
//  PinkLink
//
//  Created by S on 11/17/25.
//

import SwiftUI
import MapKit

struct MapView: View {
    private let centerCoordinate = CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.0090) // Example: Apple Park
    
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.0090),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )

    var body: some View {
        Map(position: $position) {
            Marker("Center", coordinate: centerCoordinate)
        }
        .mapStyle(.standard)
        .ignoresSafeArea()
    }
}

#Preview {
    MapView()
}
