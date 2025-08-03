//
//  SpeedometerValueDisplay.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct SpeedometerValueDisplay: View {
    let displayValue: String
    
    var body: some View {
        Text(displayValue)
            .font(.system(size: 36, weight: .bold))
            .foregroundColor(SpeedometerConstants.blueColor)
            .offset(y: 100)
    }
}