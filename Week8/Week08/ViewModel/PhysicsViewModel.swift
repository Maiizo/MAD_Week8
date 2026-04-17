//
//  PhysicsViewModel.swift
//  Week08
//
//  Created by student on 17/04/26.
//

import SwiftUI
import Combine

struct Particle: Identifiable {
    var id = UUID()
    var x: CGFloat
    var y: CGFloat
    var color: Color
    var scale: CGFloat
    var opacity: Double = 1.0
}

class PhysicsViewModel: ObservableObject {
    @Published var springOffset: CGFloat = -150
    @Published var particles: [Particle] = []
    @Published var isRevealed: Bool = false
    @Published var morphProgress: CGFloat = 0.0
    @Published var isFlipped: Bool = false
    
    func launchSpring() {
        if !particles.isEmpty { return }
                
                springOffset = 150
                
                let delayTime = DispatchTime.now() + 0.1
                DispatchQueue.main.asyncAfter(deadline: delayTime) {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0)) {
                        self.springOffset = -150
                    }
                }
            }
    
    func burstParticles() {
        if particles.count > 0 { return }
                
                let palette: [Color] = [.red, .blue, .green, .yellow, .purple, .orange]
                   particles = (0..<20).map { _ in
                    Particle(
                        x: 0,
                        y: 0,
                        color: palette.randomElement() ?? .gray,
                        scale: CGFloat.random(in: 0.5...1.5),
                        opacity: 1.0
                    )
                }
        
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                withAnimation(.easeOut(duration: 0.5)) {
                    for i in 0..<self.particles.count {
                        self.particles[i].x = CGFloat.random(in: -100...100)
                        self.particles[i].y = CGFloat.random(in: -100...100)
                    }
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.55) {
                withAnimation(.easeIn(duration: 0.3)) {
                    for i in 0..<self.particles.count {
                        self.particles[i].opacity = 0
                    }
                }
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                self.particles.removeAll()
            }
        }
    }
