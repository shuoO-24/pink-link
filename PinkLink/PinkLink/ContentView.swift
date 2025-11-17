//
//  ContentView.swift
//  PinkLink
//
//  Created by S on 11/17/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            
            Color.white.ignoresSafeArea()
            
            TabView (selection: $selectedTab) {
                
                MapView()
                    .tabItem {
                        Label("Home", systemImage: "map")
                    }
                    .tag(0)

                ChatsView()
                    .tabItem {
                        Label("Chats", systemImage: "list.bullet")
                    }
                    .tag(1)
                
            }
        }
    }
}

#Preview {
    ContentView()
}
