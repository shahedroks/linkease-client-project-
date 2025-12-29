# Firebase Setup Instructions

## Android Configuration

Your app requires a `google-services.json` file to connect to Firebase. Follow these steps:

### 1. Get your Firebase configuration file

1. Go to the [Firebase Console](https://console.firebase.google.com/)
2. Select your project (or create a new one)
3. Click the gear icon ⚙️ next to "Project Overview"
4. Select "Project settings"
5. Scroll down to "Your apps" section
6. If you don't have an Android app registered:
   - Click "Add app" → Select Android icon
   - Enter your package name: `com.example.linkease`
   - Register the app
7. Download the `google-services.json` file
8. Place it in: `android/app/google-services.json`

### 2. Verify the file location

The file structure should be:
```
android/
  app/
    google-services.json  ← Place the file here
    build.gradle
```

### 3. Rebuild the app

After adding the file, run:
```bash
flutter clean
flutter pub get
flutter run
```

## iOS Configuration (if needed)

If you're also building for iOS, you'll need `GoogleService-Info.plist` in the `ios/Runner/` directory.

## Troubleshooting

- **Error: "Failed to load FirebaseOptions from resource"**
  - Make sure `google-services.json` is in `android/app/` (not `android/`)
  - Verify the package name in the file matches `com.example.linkease`
  - Run `flutter clean` and rebuild

- **Build errors after adding the file**
  - Make sure the Google Services plugin is applied (already configured in build.gradle)
  - Sync Gradle files in Android Studio if using it

