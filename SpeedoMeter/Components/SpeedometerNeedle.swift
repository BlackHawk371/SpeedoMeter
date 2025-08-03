//
//  SpeedometerNeedle.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct SpeedometerNeedle: View {
    let needleAngle: Double
    
    var body: some View {
        RoundedRectangle(cornerRadius: 2.5)
            .fill(SpeedometerConstants.blueColor)
            .frame(width: SpeedometerConstants.needleWidth, height: SpeedometerConstants.needleHeight)
            .offset(y: -60)
            .rotationEffect(.degrees(needleAngle))
            .animation(.easeInOut(duration: SpeedometerConstants.animationDuration), value: needleAngle)
    }
}