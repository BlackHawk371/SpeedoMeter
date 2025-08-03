//
//  SpeedometerConstants.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct SpeedometerConstants {
    static let animationDuration: Double = 2.0
    static let arcAnimationDuration: Double = 3.0
    static let maxValue: Double = 100000
    static let speedometerSize: CGFloat = 328
    static let needleWidth: CGFloat = 5
    static let needleHeight: CGFloat = 120
    static let centerHubSize: CGFloat = 62
    static let arcLineWidth: CGFloat = 8
    
    // Colors
    static let blueColor = Color(red: 0.329, green: 0.624, blue: 0.804) // #549FCD
    static let darkColor = Color(red: 0.063, green: 0.094, blue: 0.125) // #101820
    static let grayColor = Color(red: 0.757, green: 0.780, blue: 0.804) // #C1C7CD
    static let innerGrayColor = Color(red: 0.404, green: 0.431, blue: 0.459) // #676E75
    static let backgroundColor = Color(red: 0.9, green: 0.9, blue: 0.9)
    
    // Scale points for needle angle calculation
    static let needleScalePoints: [(value: Double, angle: Double)] = [
        (0, 225),       // 0 - bottom-left
        (1000, 270),    // 1k - left side
        (5000, 315),    // 5k - bottom-left
        (10000, 360),   // 10k - bottom center
        (25000, 405),   // 25k - bottom-right
        (50000, 450),   // 50k - right side
        (100000, 495)   // 100k - top-right
    ]
    
    // Scale points for arc angle calculation
    static let arcScalePoints: [(value: Double, angle: Double)] = [
        (0, 135),       // 0 - top-left (start)
        (1000, 180),    // 1k - left side
        (5000, 225),    // 5k - bottom-left
        (10000, 270),   // 10k - bottom center
        (25000, 315),   // 25k - bottom-right
        (50000, 360),   // 50k - right side
        (100000, 405)   // 100k - top-right
    ]
    
    // Scale data for number labels
    static let scaleData: [(value: String, angle: Double)] = [
        ("0", 135),      // Top-left (starting position)
        ("1k", 180),     // Left side
        ("5k", 225),     // Bottom-left
        ("10k", 270),    // Bottom center
        ("25k", 315),    // Bottom-right
        ("50k", 0),      // Right side
        ("100k+", 45)   // Top-right (ending position)
    ]
}