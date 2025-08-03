//
//  SpeedometerCalculations.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import Foundation

struct SpeedometerCalculations {
    
    /// Calculate needle angle based on current value
    static func getNeedleAngle(for value: Double) -> Double {
        let clampedValue = min(value, SpeedometerConstants.maxValue)
        
        // Find the correct segment and interpolate
        for i in 0..<(SpeedometerConstants.needleScalePoints.count - 1) {
            let current = SpeedometerConstants.needleScalePoints[i]
            let next = SpeedometerConstants.needleScalePoints[i + 1]
            
            if clampedValue >= current.value && clampedValue <= next.value {
                let progress = (clampedValue - current.value) / (next.value - current.value)
                let interpolatedAngle = current.angle + (progress * (next.angle - current.angle))
                return interpolatedAngle
            }
        }
        
        return 225  // Default to 0 position
    }
    
    /// Calculate arc angle based on current value
    static func getArcAngle(for value: Double) -> Double {
        let clampedValue = min(value, SpeedometerConstants.maxValue)
        
        // Find the correct segment and interpolate
        for i in 0..<(SpeedometerConstants.arcScalePoints.count - 1) {
            let current = SpeedometerConstants.arcScalePoints[i]
            let next = SpeedometerConstants.arcScalePoints[i + 1]
            
            if clampedValue >= current.value && clampedValue <= next.value {
                let progress = (clampedValue - current.value) / (next.value - current.value)
                let interpolatedAngle = current.angle + (progress * (next.angle - current.angle))
                return interpolatedAngle
            }
        }
        
        return 135  // Default to 0 position
    }
    
    /// Format value for display (e.g., 1500 -> "1.5k")
    static func formatValue(_ value: Double) -> String {
        if value >= 1000 {
            return String(format: "%.1fk", value / 1000)
        } else {
            return String(format: "%.0f", value)
        }
    }
}