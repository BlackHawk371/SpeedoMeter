//
//  SpeedScaleNumbers.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

/// View for displaying scale numbers around the speedometer
struct SpeedScaleNumbers: View {
    var body: some View {
        ForEach(0..<SpeedometerConstants.scaleData.count, id: \.self) { index in
            let data = SpeedometerConstants.scaleData[index]
            
            Text(data.value)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.7), radius: 2, x: 1, y: 1)
                .position(
                    x: 164 + cos(data.angle * .pi / 180) * 140,
                    y: 164 + sin(data.angle * .pi / 180) * 140
                )
        }
    }
}