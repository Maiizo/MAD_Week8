//
//  PhysicsLabView.swift
//  Week08
//
//  Created by student on 17/04/26.
//


import SwiftUI

struct PhysicsLabView: View {
    @StateObject private var vm = PhysicsViewModel()
    
    private let gridColors: [Color] = [
        .red, .orange, .yellow, .green, .cyan, .blue, .indigo, .purple, .red
    ]
    
    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    VStack(spacing: 16) {
                        HStack {
                            Image(systemName: "tornado")
                            Text("Spring Effect")
                                .font(.headline)
                            Spacer()
                        }
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 15)
                            Circle()
                                .fill(Color.purple)
                                .frame(width: 40, height: 40)
                                .offset(x: vm.springOffset)
                        }
                        
                        Button(action: {
                            vm.launchSpring()
                        }) {
                            Text("Launch Spring")
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.purple)
                    }
                    .modifier(LabCardModifier())
                    
                    VStack(spacing: 16) {
                        HStack {
                            Image(systemName: "burst.fill")
                            Text("Particle Burst")
                                .font(.headline)
                            Spacer()
                        }
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 150)
                            
                            ForEach(vm.particles) { p in
                                Circle()
                                    .fill(p.color)
                                    .frame(width: 15 * p.scale, height: 15 * p.scale)
                                    .offset(x: p.x, y: p.y)
                                    .opacity(p.opacity)
                            }
                        }
                        
                        Button(action: {
                            vm.burstParticles()
                        }) {
                            Text("Burst!")
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.pink)
                    }
                    .modifier(LabCardModifier())
             
                    
                    VStack(spacing: 16) {
                        HStack {
                            Image(systemName: "square.grid.3x2.fill")
                            Text("Stagger Reveal")
                                .font(.headline)
                            Spacer()
                        }
                        
                        
                        let cols = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
                        
                        LazyVGrid(columns: cols, spacing: 10) {
                            ForEach(0..<9, id: \.self) { idx in
                                let r = idx / 3
                                let c = idx % 3
                                let animDelay = Double(r + c) * 0.15
                                
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(gridColors[idx])
                                    .frame(height: 50)
                                    .opacity(vm.isRevealed ? 1.0 : 0.0)
                                    .scaleEffect(vm.isRevealed ? 1.0 : 0.5)
                                    .animation(.spring().delay(animDelay), value: vm.isRevealed)
                            }
                        }
                        
                        HStack(spacing: 20) {
                            Button("Reveal") { vm.isRevealed = true }
                                .buttonStyle(.borderedProminent)
                                .tint(.green)
                            Button("Hide") { vm.isRevealed = false }
                                .buttonStyle(.borderedProminent)
                                .tint(.gray)
                        }
                    }
                    .modifier(LabCardModifier())
                    
                   
                    VStack(spacing: 16) {
                        HStack {
                            Image(systemName: "seal.fill")
                            Text("Morph Shape")
                                .font(.headline)
                            Spacer()
                        }
                        
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 150)
                            
                            MorphingPolygon(morphProgress: vm.morphProgress)
                                .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 100, height: 100)
                        }
                        Text("Morph: \(Int(vm.morphProgress * 100))%")
                        Slider(value: $vm.morphProgress, in: 0...1)
                    }
                    .modifier(LabCardModifier())
                    
                 
                    VStack(spacing: 16) {
                        HStack {
                            Image(systemName: "arrow.trianglehead.left.and.right.righttriangle.left.righttriangle.right")
                            Text("3D Flip Card")
                                .font(.headline)
                            Spacer()
                        }
                        
                        ZStack {
                      
                            RoundedRectangle(cornerRadius: 15)
                                .fill(LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing))
                                .frame(height: 120)
                                .overlay(
                                    VStack {
                                        Image(systemName: "creditcard.fill").font(.largeTitle).foregroundColor(.white)
                                        Text("Front").font(.title3).bold().foregroundColor(.white)
                                    }
                                )
                                .opacity(vm.isFlipped ? 0 : 1)
                            
                        
                            RoundedRectangle(cornerRadius: 15)
                                .fill(LinearGradient(colors: [.orange, .pink], startPoint: .leading, endPoint: .trailing))
                                .frame(height: 120)
                                .overlay(
                                    VStack {
                                        Image(systemName: "checkmark.seal.fill").font(.largeTitle).foregroundColor(.white)
                                        Text("Back").font(.title3).bold().foregroundColor(.white)
                                    }
                                )
                                .opacity(vm.isFlipped ? 1 : 0)
                                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
                        }
                        .rotation3DEffect(Angle(degrees: vm.isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
                        .animation(.easeInOut(duration: 0.6), value: vm.isFlipped)
                        
                        Button(action: {
                            vm.isFlipped.toggle()
                        }) {
                            Text(vm.isFlipped ? "Flip Back" : "Flip Card")
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .modifier(LabCardModifier())
                    
                }
                .padding()
            }
            .navigationTitle("Physics Lab")
        }
    }
}


struct LabCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color(white: 0.973))
            )
            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct MorphingPolygon: Shape {
    var morphProgress: CGFloat
    
    var animatableData: CGFloat {
        get { morphProgress }
        set { morphProgress = newValue }
    }
    
    func path(in rect: CGRect) -> Path {
        var shapePath = Path()
        let midPoint = CGPoint(x: rect.midX, y: rect.midY)
        let maxRadius = min(rect.width, rect.height) / 2.0
        let edgeCount = 8

        let innerRadius = maxRadius * cos(.pi / 4.0)
        
        for vertex in 0..<edgeCount {
            let degreeAngle = (Double(vertex) * (360.0 / Double(edgeCount))) - 90.0
            let radianAngle = degreeAngle * .pi / 180.0
            
            var r = maxRadius
            
            if vertex % 2 != 0 {
                r = maxRadius - ((maxRadius - innerRadius) * morphProgress)
            }
            
            let targetX = midPoint.x + CGFloat(cos(radianAngle)) * r
            let targetY = midPoint.y + CGFloat(sin(radianAngle)) * r
            
            if vertex == 0 {
                shapePath.move(to: CGPoint(x: targetX, y: targetY))
            } else {
                shapePath.addLine(to: CGPoint(x: targetX, y: targetY))
            }
        }
        shapePath.closeSubpath()
        return shapePath
    }
}

#Preview {
    PhysicsLabView()
}
