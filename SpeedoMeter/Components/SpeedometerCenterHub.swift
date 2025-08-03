//
//  SpeedometerCenterHub.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct SpeedometerCenterHub: View {
    var body: some View {
        Circle()
            .fill(SpeedometerConstants.darkColor)
            .frame(width: SpeedometerConstants.centerHubSize, height: SpeedometerConstants.centerHubSize)
            .shadow(color: .black.opacity(0.5), radius: 2, x: 0, y: 2)
    }
}