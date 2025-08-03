//
//  ContentView.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import Foundation
import SwiftUI

struct ContentView: View {
    // MARK: - ViewModel
    @StateObject private var viewModel = SpeedometerViewModel()
    
    // MARK: - Body
    var body: some View {
        ZStack {
            // Background
            SpeedometerConstants.backgroundColor.ignoresSafeArea()
            
            VStack(spacing: 40) {
                Spacer()
                
                SpeedometerView(viewModel: viewModel)
                
                InputSection(viewModel: viewModel)
                
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}