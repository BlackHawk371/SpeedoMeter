# 🏎️ SpeedoMeter - SwiftUI Racing Speedometer

A beautiful, animated speedometer component built with SwiftUI following MVVM architecture pattern.

## ✨ Features

- 🎨 **Beautiful Design**: Gradient backgrounds with racing-inspired visuals
- 🔄 **Smooth Animations**: Needle and progress arc animate synchronously
- 📱 **Interactive Input**: Text field for entering speed values
- 🎯 **Accurate Positioning**: Needle points precisely to submitted values
- 📊 **Progress Arc**: Blue arc that follows needle movement
- 🏁 **Racing Feel**: Animations designed for speedometer experience
- 🔢 **Smart Formatting**: Values display with "k" notation (e.g., "15.2k")
- ⚡ **Performance**: Capped at 100k for animations, unlimited for display

## 🏗️ Architecture

This project follows **MVVM (Model-View-ViewModel)** pattern for clean, maintainable code:

```
SpeedoMeter/
├── Models/                     # Data layer
│   ├── SpeedometerConstants.swift
│   └── SpeedometerModel.swift
├── ViewModels/                 # Business logic
│   └── SpeedometerViewModel.swift
├── Views/Components/           # UI components
│   ├── SpeedometerView.swift
│   ├── SpeedometerBackground.swift
│   ├── SpeedometerArc.swift
│   ├── SpeedometerNeedle.swift
│   ├── SpeedometerCenterHub.swift
│   ├── SpeedometerValueDisplay.swift
│   ├── SpeedScaleNumbers.swift
│   └── InputSection.swift
├── Utilities/                  # Pure functions
│   └── SpeedometerCalculations.swift
└── ContentView.swift          # Main coordinator
```

## 🎮 How to Use

1. **Clone the repository**
   ```bash
   git clone https://github.com/[your-username]/SpeedoMeter.git
   cd SpeedoMeter
   ```

2. **Open in Xcode**
   ```bash
   open SpeedoMeter.xcodeproj
   ```

3. **Run the app**
   - Select your target device/simulator
   - Press `Cmd + R` to build and run

4. **Interact with the speedometer**
   - Enter a value in the text field
   - Tap "Submit" to animate the needle
   - Watch the synchronized needle and arc animation

## 🎯 Key Components

### SpeedometerViewModel
- Manages all speedometer state and business logic
- Handles input validation and animations
- Provides reactive data binding to views

### Custom Shapes
- **SpeedometerArc**: Custom `Shape` for the progress arc
- **Synchronized Animation**: Arc follows needle movement precisely

### Animation System
- **Clockwise Movement**: Ensures proper speedometer behavior
- **Smooth Transitions**: 1.5-second easing animations
- **Reset & Animate**: Starts from 0 and animates to target

## 🛠️ Technical Details

- **Platform**: iOS 15.0+
- **Language**: Swift 5.0+
- **Framework**: SwiftUI
- **Architecture**: MVVM
- **Animation**: Core Animation with SwiftUI

## 📱 Screenshots

[Add screenshots of your app here]

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by racing speedometer designs
- Built with SwiftUI's powerful animation system
- Follows Apple's design guidelines

---

⭐ **Star this repo if you found it helpful!**