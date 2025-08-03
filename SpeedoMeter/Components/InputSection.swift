//
//  InputSection.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import SwiftUI

struct InputSection: View {
    @ObservedObject var viewModel: SpeedometerViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            HStack(spacing: 15) {
                TextField("Enter value", text: $viewModel.inputValue)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.numberPad)
                    .frame(maxWidth: 220)
                    .font(.system(size: 16))
                
                Button("Submit") {
                    viewModel.submitValue()
                }
                .buttonStyle(.borderedProminent)
                .tint(SpeedometerConstants.blueColor)
                .font(.system(size: 16, weight: .medium))
                .disabled(viewModel.isAnimating)
            }
        }
    }
}