//
//  ContentView.swift
//  MapUiKitDemo
//
//  Created by AG on 11/17/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    
    let itecCampus = CLLocationCoordinate2D(
        latitude: 25.901700,
        longitude: -97.510898)
    
    let mainCampus = CLLocationCoordinate2D(
        latitude: 25.891461,
        longitude: -97.493022)
    
    let lighthousePI = CLLocationCoordinate2D(
        latitude: 26.077800,
        longitude: -97.207500)
    
    let spaceX = CLLocationCoordinate2D(
        latitude: 25.987405,
        longitude: -97.185659)
    
    // My Markers
    let sunriseMall = CLLocationCoordinate2D(
        latitude: 25.954097,
        longitude: -97.503219)
    
    let bnMcallen = CLLocationCoordinate2D(
        latitude: 26.195995,
        longitude: -98.259285)
    
    let fishingPI = CLLocationCoordinate2D(
        latitude: 26.118742,
        longitude: -97.169901)
    
    @State var camera: MapCameraPosition = .automatic
    var body: some View {
        Map(position: $camera) {
            Marker("ITEC Campus", systemImage: "graduationcap.circle.fill",
                   coordinate: itecCampus)
            .tint(.brown)
            
            Marker("Main Campus", systemImage: "graduationcap.circle.fill",
                   coordinate: mainCampus)
            .tint(.brown)
            
            Marker("Lighthouse Port Isabel", systemImage: "light.beacon.max.fill",
                   coordinate: lighthousePI)
            .tint(.yellow)
            
            Marker("Space X Brownsville", systemImage: "moon.circle.fill",
                   coordinate: spaceX)
            .tint(.gray)
            
            Marker("Sunrise Mall", systemImage: "building.2.crop.circle",
                   coordinate: sunriseMall)
            .tint(.red)
            
            Marker("Barnes & Noble McAllen", systemImage: "book.circle.fill",
                   coordinate: bnMcallen)
            .tint(.green)
            
            Marker("Fishing Point SPI", systemImage: "figure.fishing.circle.fill",
                   coordinate: fishingPI)
            .tint(.blue)
            
        }
        .safeAreaInset(edge: .bottom){
            HStack {
                Spacer()
                
                Button {
                    // Center on ITEC Campus
                    camera = .region(MKCoordinateRegion(center: itecCampus, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("ITEC Campus")
                }
                
                Button {
                    // Center on Barnes & Noble McA
                    camera = .region(MKCoordinateRegion(center: bnMcallen, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("B&N McAllen")
                }
                Spacer()
            }
            .padding(.top)
            .background(.thinMaterial)
        }
        
        .mapStyle(.imagery)
        
    }
}

#Preview {
    ContentView()
}
