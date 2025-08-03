//
//  SpeedometerView.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct SpeedometerView: View {
    @ObservedObject var viewModel: SpeedometerViewModel
    
    var body: some View {
        ZStack {
            SpeedometerBackground()
            
            SpeedometerArc(arcAngle: viewModel.arcAngle)
                .stroke(
                    SpeedometerConstants.blueColor,
                    style: StrokeStyle(lineWidth: SpeedometerConstants.arcLineWidth, lineCap: .round)
                )
                .frame(width: SpeedometerConstants.speedometerSize, height: SpeedometerConstants.speedometerSize)
                .animation(.easeInOut(duration: SpeedometerConstants.arcAnimationDuration), value: viewModel.arcAngle)
            
            SpeedScaleNumbers()
            SpeedometerCenterHub()
            SpeedometerNeedle(needleAngle: viewModel.needleAngle)
            SpeedometerValueDisplay(displayValue: viewModel.displayValue)
        }
        .frame(width: SpeedometerConstants.speedometerSize, height: SpeedometerConstants.speedometerSize)
    }
}