//
//  SpeedometerModel.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import Foundation

// MARK: - Models
struct SpeedometerReading {
    let value: Double
    let displayValue: String
    let needleAngle: Double
    let arcAngle: Double
    
    init(value: Double, displayValue: String? = nil) {
        self.value = value
        self.displayValue = displayValue ?? SpeedometerCalculations.formatValue(value)
        self.needleAngle = SpeedometerCalculations.getNeedleAngle(for: value)
        self.arcAngle = SpeedometerCalculations.getArcAngle(for: value)
    }
}

struct SpeedometerState {
    var currentReading: SpeedometerReading
    var inputValue: String
    var isAnimating: Bool
    
    init() {
        self.currentReading = SpeedometerReading(value: 0)
        self.inputValue = ""
        self.isAnimating = false
    }
}

enum SpeedometerError: Error, LocalizedError {
    case invalidInput
    case negativeValue
    case exceededMaxValue
    
    var errorDescription: String? {
        switch self {
        case .invalidInput:
            return "Invalid input format"
        case .negativeValue:
            return "Value cannot be negative"
        case .exceededMaxValue:
            return "Value exceeds maximum limit"
        }
    }
}