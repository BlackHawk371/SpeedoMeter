//
//  SpeedometerBackground.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct SpeedometerBackground: View {
    var body: some View {
        ZStack {
            // Outer circle with radial gradient
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(stops: [
                            .init(color: SpeedometerConstants.darkColor, location: 0.795),
                            .init(color: SpeedometerConstants.grayColor, location: 1.0)
                        ]),
                        center: .center,
                        startRadius: 0,
                        endRadius: 164
                    )
                )
                .frame(width: 328, height: 328)
            
            // Inner circle with linear gradient
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            SpeedometerConstants.innerGrayColor,
                            SpeedometerConstants.darkColor
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 309, height: 309)
                .shadow(color: .black.opacity(0.25), radius: 4, x: 0, y: 4)
        }
    }
}