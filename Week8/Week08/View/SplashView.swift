//
//  SplashView.swift
//  Week08
//
//  Created by student on 17/04/26.
//

import SwiftUI

struct SplashView: View {
    @EnvironmentObject var appState: AppState
    
    @State private var bgRotation: Double = 0.0
    @State private var logoScale: Double = 0.0
    @State private var logoRotation: Double = 0.0
    @State private var textOpacity: Double = 0.0
    @State private var buttonOpacity: Double = 0.0
    @State private var buttonBaseScale: CGFloat = 0.0
    @State private var buttonBreathingScale: CGFloat = 1.0
    
    var body: some View {
        ZStack {
            AngularGradient(colors: [.teal, .purple, .blue, .teal], center: .center)
                .scaleEffect(3.0)
                .rotationEffect(.degrees(bgRotation))
                .ignoresSafeArea()
                .onAppear {
                    let continuousAnimation = Animation.linear(duration: 10).repeatForever(autoreverses: false)
                    withAnimation(continuousAnimation) {
                        bgRotation = 360.0
                    }
                }
            
            Spacer()
            
            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .scaleEffect(logoScale)
                    .rotationEffect(Angle(degrees: logoRotation))
                
                VStack {
                    Text("Animation")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Playground")
                        .font(.headline)
                        .opacity(0.8)
                }
                .foregroundColor(.white)
                .opacity(textOpacity)
                
                Button(action: {
                    withAnimation {
                        appState.showSplash = false
                    }
                }) {
                    HStack {
                        Text("Enter Playground")
                        Image(systemName: "arrow.right.circle.fill")
                    }
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(25)
                    .shadow(color: .white.opacity(0.8), radius: buttonBreathingScale > 1.0 ? 15 : 0)
                }
                .opacity(buttonOpacity)
                .scaleEffect(buttonBaseScale * buttonBreathingScale)
            }
        }
        .onAppear {
            triggerEntranceAnimations()
        }
    }
    

    private func triggerEntranceAnimations() {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.6).delay(0.2)) {
            logoScale = 1.0
            logoRotation = 0.0
        }
        withAnimation(.easeIn.delay(1.0)) {
            textOpacity = 1.0
        }
        withAnimation(.easeIn.delay(1.5)) {
            buttonOpacity = 1.0
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.5).delay(1.5)) {
            buttonBaseScale = 1.0
        }
        withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true).delay(2.0)) {
            buttonBreathingScale = 1.1
        }
    }
}

#Preview {
    SplashView()
}
