# Shake X App 📱

A Flutter application that demonstrates native Android integration with shake detection and battery level monitoring.

## Features ✨

- **Shake Detection**: Detects device shake gestures and displays inspirational quotes
- **Battery Monitor**: Real-time battery level monitoring with visual indicator
- **Native Integration**: Uses Android platform channels for sensor and battery access

## Screenshots 📸

- Shake to get random motivational quotes
- Live battery percentage display
- Smooth animations and modern UI

## Requirements 📋

- Flutter SDK (3.0+)
- Android Studio / VS Code
- Android device or emulator (API 21+)

## Installation 🚀

1. Clone the repository:
```bash
git clone https://github.com/yourusername/shake_x_app.git
cd shake_x_app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure 📁

```
lib/
├── main.dart              # App entry point
├── pages/
│   ├── home_page.dart     # Home screen with battery monitor
│   └── shake_page.dart    # Shake detection screen
└── services/
    ├── battery_service.dart    # Battery level stream
    └── shake_detector.dart     # Shake detection stream

android/
└── app/src/main/kotlin/
    └── MainActivity.kt    # Native Android code
```

## How It Works 🔧

### Battery Monitoring
- Uses Android `BatteryManager` API
- Updates every 5 seconds via EventChannel
- Displays percentage with colored progress indicator

### Shake Detection
- Uses Android `Accelerometer` sensor
- Detects shake gestures with threshold of 800
- Triggers quote generation on shake event

## Platform Channels 📡

The app uses two EventChannels:

- `battery_level_stream` - Streams battery percentage
- `shake_event_channel` - Streams shake events

## Usage 💡

1. Launch the app to see current battery level
2. Navigate to "Shake Page"
3. Shake your device to get random quotes
4. Enjoy motivational messages!

## Customization 🎨

### Add More Quotes
Edit the `quotes` list in `shake_page.dart`:
```dart
final List<String> quotes = [
  'Your custom quote here',
  // Add more quotes...
];
```

### Adjust Shake Sensitivity
Modify the threshold in `MainActivity.kt`:
```kotlin
if (speed > 800) { // Change this value
    shakeEventSink?.success(null)
}
```

### Change Battery Update Interval
Update the interval in `MainActivity.kt`:
```kotlin
private val updateIntervalMillis = 5000L // milliseconds
```

## Permissions 🔐

No special permissions required! The app uses:
- Accelerometer sensor (no permission needed)
- Battery status (no permission needed)

## Troubleshooting 🔍

**Shake not detected?**
- Try shaking harder or adjust the threshold value
- Ensure you're testing on a physical device (not emulator)

**Battery not updating?**
- Check that the EventChannel is properly connected
- Verify MainActivity.kt is configured correctly

## Contributing 🤝

Contributions are welcome! Please feel free to submit a Pull Request.

## License 📄

This project is licensed under the MIT License - see the LICENSE file for details.

## Author ✍️

Created with ❤️ using Flutter

---

**Happy Shaking! 🎉**