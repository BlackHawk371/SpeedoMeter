//
//  SpeedometerViewModel.swift
//  SpeedoMeter
//
//  Created by BlackHawk on 03/08/2025.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class SpeedometerViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published private(set) var state = SpeedometerState()
    @Published var inputValue: String = "" {
        didSet {
            state.inputValue = inputValue
        }
    }
    
    // MARK: - Computed Properties
    var currentValue: Double {
        state.currentReading.value
    }
    
    var displayValue: String {
        state.currentReading.displayValue
    }
    
    var needleAngle: Double {
        state.currentReading.needleAngle
    }
    
    var arcAngle: Double {
        state.currentReading.arcAngle
    }
    
    var isAnimating: Bool {
        state.isAnimating
    }
    
    // MARK: - Private Properties
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    init() {
        setupBindings()
    }
    
    // MARK: - Public Methods
    func submitValue() {
        guard validateInput() else { return }
        
        guard let value = Double(inputValue), value >= 0 else {
            handleError(.invalidInput)
            return
        }
        
        if value < 0 {
            handleError(.negativeValue)
            return
        }
        
        animateToValue(value)
        clearInput()
    }
    
    func resetSpeedometer() {
        updateReading(to: 0)
    }
    
    func testWithValue(_ value: Double) {
        animateToValue(value)
    }
    
    // MARK: - Private Methods
    private func setupBindings() {
        // Additional reactive bindings can be added here
    }
    
    private func validateInput() -> Bool {
        return !inputValue.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private func animateToValue(_ value: Double) {
        // Reset to 0 first
        updateReading(to: 0)
        state.isAnimating = true
        
        // Animate to target value after a brief delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { [weak self] in
            self?.performAnimation(to: value)
        }
    }
    
    private func performAnimation(to value: Double) {
        withAnimation(.easeInOut(duration: SpeedometerConstants.animationDuration)) {
            // Clamp needle/arc animation to max value but keep original display value
            let clampedValue = min(value, SpeedometerConstants.maxValue)
            
            // If original value exceeds max, override display value to show full value
            if value > SpeedometerConstants.maxValue {
                let originalDisplayValue = SpeedometerCalculations.formatValue(value)
                state.currentReading = SpeedometerReading(value: clampedValue, displayValue: originalDisplayValue)
            } else {
                state.currentReading = SpeedometerReading(value: clampedValue)
            }
            
            state.isAnimating = false
        }
    }
    
    private func updateReading(to value: Double) {
        state.currentReading = SpeedometerReading(value: value)
    }
    
    private func clearInput() {
        inputValue = ""
        dismissKeyboard()
    }
    
    private func dismissKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    
    private func handleError(_ error: SpeedometerError) {
        // Handle errors (could show alerts, logs, etc.)
        print("Speedometer Error: \(error.localizedDescription)")
    }
}