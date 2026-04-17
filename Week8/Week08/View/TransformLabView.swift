//
//  TransformLabView.swift
//  Week08
//
//  Created by student on 17/04/26.
//

import SwiftUI

struct TransformLabView: View {
    @StateObject private var vm = TransformViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(colors: [.blue, .purple], startPoint: .top, endPoint: .bottom))
                            .frame(width: 150, height: 150)
                        Image(systemName: "star.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.white)
                    }
                    .padding(.vertical, 50)
                    .padding(.horizontal, 100)
                    .cornerRadius(20)
                    .scaleEffect(vm.isScaling ? vm.scaleValue * 1.2 : vm.scaleValue)
                    .rotationEffect(.degrees(vm.isRotating ? vm.rotationValue + 360 : vm.rotationValue))
                    .opacity(vm.isOpacity ? 0.2 : vm.opacityValue)
                    .hueRotation(.degrees(vm.isHue ? 360 : vm.hueValue))
                  
                    .animation(vm.isScaling ? Animation.easeInOut(duration: 1).repeatForever(autoreverses: true) :
                        .default, value: vm.isScaling)
                    .animation(vm.isRotating ? Animation.linear(duration: 2).repeatForever(autoreverses: false) : .default, value: vm.isRotating)
                    .animation(vm.isOpacity ? Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true) : .default, value: vm.isOpacity)
                    .animation(vm.isHue ? Animation.easeInOut(duration: 2).repeatForever(autoreverses: true) : .default, value: vm.isHue)
                    
                    Divider()
                    
                    VStack {
                        ControlSection(title: "Scale", icon: "arrow.up.left.and.arrow.down.right", sliderValue: $vm.scaleValue, range: 0.5...2.0, toggleValue: $vm.isScaling)
                        ControlSection(title: "Rotation", icon: "arrow.trianglehead.2.counterclockwise.rotate.90", sliderValue: $vm.rotationValue, range: -180...180, toggleValue: $vm.isRotating)
                        ControlSection(title: "Opacity", icon: "circle.lefthalf.filled", sliderValue: $vm.opacityValue, range: 0.0...1.0, toggleValue: $vm.isOpacity)
                        ControlSection(title: "Hue", icon: "paintpalette.fill", sliderValue: $vm.hueValue, range: 0...360, toggleValue: $vm.isHue)
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("Transform Lab")
        }
    }
}

struct ControlSection: View {
    var title: String
    var icon: String
    @Binding var sliderValue: Double
    var range: ClosedRange<Double>
    @Binding var toggleValue: Bool
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: icon)
                Text(title).font(.headline)
            }
            HStack {
                Text("\(title): \(sliderValue)").font(.system(size: 12))
                Spacer()
                Toggle("", isOn: $toggleValue).labelsHidden()
            }
            Slider(value: $sliderValue, in: range)
                .disabled(toggleValue)
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 15).fill(Color(red: 0.973, green: 0.973, blue: 0.973)))
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)    }
}

extension ControlSection {
    init(title: String, icon: String, sliderValue: Binding<CGFloat>, range: ClosedRange<CGFloat>, toggleValue: Binding<Bool>) {
        self.title = title
        self.icon = icon
        self._sliderValue = Binding(
            get: { Double(sliderValue.wrappedValue) },
            set: { sliderValue.wrappedValue = CGFloat($0) })
        self.range = Double(range.lowerBound)...Double(range.upperBound)
        self._toggleValue = toggleValue
    }
}

#Preview {
    TransformLabView()
}
