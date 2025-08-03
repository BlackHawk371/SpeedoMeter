//
//  SpeedometerArc.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

/// Custom shape for the speedometer progress arc
struct SpeedometerArc: Shape {
    var arcAngle: Double
    
    var animatableData: Double {
        get { arcAngle }
        set { arcAngle = newValue }
    }
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2 - 10
        
        // Only draw arc if there's movement from start position
        if arcAngle > 135 {
            path.addArc(
                center: center,
                radius: radius,
                startAngle: Angle.degrees(135),
                endAngle: Angle.degrees(arcAngle),
                clockwise: false  // SwiftUI: false = visually clockwise
            )
        }
        
        return path
    }
}