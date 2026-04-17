//
//  ContentView.swift
//  Week08
//
//  Created by student on 17/04/26.
//

import SwiftUI
import Combine

class AppState: ObservableObject {
    @Published var showSplash: Bool = true
}

struct ContentView: View {
     @StateObject private var appState = AppState()
    
    var body: some View {
        Group {
            if appState.showSplash {
                SplashView()
            } else {
                MainTabView()
            }
        }
         .environmentObject(appState)
        .animation(.easeInOut, value: appState.showSplash)
    }
}

#Preview {
    ContentView()
}
