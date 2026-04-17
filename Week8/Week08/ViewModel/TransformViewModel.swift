//
//  TransformViewModel.swift
//  Week08
//
//  Created by student on 17/04/26.
//

import SwiftUI
import Combine

class TransformViewModel: ObservableObject {
    @Published var scaleValue: CGFloat = 1.0
    @Published var isScaling: Bool = false
    
    @Published var rotationValue: Double = 0.0
    @Published var isRotating: Bool = false
    
    @Published var opacityValue: Double = 1.0
    @Published var isOpacity: Bool = false
    
    @Published var hueValue: Double = 0.0
    @Published var isHue: Bool = false
}
