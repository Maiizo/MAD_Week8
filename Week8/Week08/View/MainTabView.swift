//
//  MainTabView.swift
//  Week08
//
//  Created by student on 17/04/26.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            TransformLabView()
                .tabItem {
                    Label("Transform", systemImage: "wand.and.stars")
                }
            PhysicsLabView()
                .tabItem {
                    Label("Physics Lab", systemImage: "bolt.circle")
                }
        }.tint(.purple) 
    }
}

#Preview {
    MainTabView()
}
