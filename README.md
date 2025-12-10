# HandyMan Mobile App

Flutter mobile application for the HandyMan gig economy platform.

## Features

### Homeowner App
- 📝 **Post Jobs** - Describe jobs with natural language
- 📸 **Photo Upload** - AI analyzes photos for accurate estimates
- 📍 **Location Management** - Save multiple properties
- 📊 **Job Tracking** - View all your posted jobs and their status

### Provider App
- 💳 **Tinder-Style Job Browsing** - Swipe right to accept, left to pass
- 📍 **Location-Based** - See jobs near you
- 💰 **Dynamic Pricing** - AI-powered fair pricing
- 🎯 **First-to-Claim** - Instant booking on acceptance

## Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK
- iOS Simulator / Android Emulator or physical device
- Running HandyMan backend API

## Installation

### 1. Install Flutter

Follow the [official Flutter installation guide](https://docs.flutter.dev/get-started/install) for your platform.

### 2. Clone and Setup

```bash
cd mobile
flutter pub get
```

### 3. Configure API Endpoint

Edit `lib/services/api_service.dart` and update the `baseUrl`:

```dart
// For iOS Simulator
static const String baseUrl = 'http://localhost:8000/api/v1';

// For Android Emulator
static const String baseUrl = 'http://10.0.2.2:8000/api/v1';

// For Physical Device (replace with your computer's IP)
static const String baseUrl = 'http://192.168.1.100:8000/api/v1';
```

### 4. Run the App

```bash
# List available devices
flutter devices

# Run on iOS Simulator
flutter run -d iPhone

# Run on Android Emulator
flutter run -d emulator-5554

# Run on physical device
flutter run
```

## Platform-Specific Setup

### iOS

```bash
cd ios
pod install
cd ..
flutter run -d iPhone
```

**Required Info.plist permissions:**
- Camera access (NSCameraUsageDescription)
- Photo library (NSPhotoLibraryUsageDescription)
- Location when in use (NSLocationWhenInUseUsageDescription)

### Android

Update `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user.dart
│   ├── job.dart
│   └── location.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   ├── job_provider.dart
│   └── location_provider.dart
├── services/                 # API services
│   └── api_service.dart
└── screens/                  # UI screens
    ├── splash_screen.dart
    ├── auth/
    │   ├── login_screen.dart
    │   └── register_screen.dart
    ├── homeowner/
    │   ├── homeowner_home.dart
    │   ├── post_job_screen.dart
    │   └── my_jobs_screen.dart
    └── provider/
        ├── provider_home.dart
        └── job_swipe_screen.dart
```

## Usage

### Register as Homeowner

1. Launch the app
2. Tap "Sign up"
3. Select "Homeowner"
4. Fill in your details
5. Create an account

### Register as Provider

1. Launch the app
2. Tap "Sign up"
3. Select "Provider"
4. Fill in your details
5. **Select job types** you can handle
6. Create an account

### Post a Job (Homeowner)

1. Navigate to "Post Job" tab
2. Describe your job (e.g., "Need driveway snow removal")
3. Optionally add photos
4. Select property location
5. Tap "Post Job"
6. AI will analyze and create job listings

### Find Jobs (Provider)

1. App requests location permission
2. Swipe through nearby jobs
3. **Swipe right** to accept and claim job
4. **Swipe left** to pass
5. View accepted jobs in "My Jobs"

## Dependencies

- **provider** - State management
- **go_router** - Navigation
- **http** & **dio** - API calls
- **image_picker** - Photo capture/selection
- **geolocator** - Location services
- **google_maps_flutter** - Map display
- **flutter_card_swiper** - Tinder-style swipe
- **shared_preferences** - Local storage
- **google_fonts** - Typography

## API Integration

The app connects to the HandyMan FastAPI backend:

- **Auth**: `/api/v1/auth/*`
- **Jobs**: `/api/v1/jobs/*`
- **Locations**: `/api/v1/locations/*`
- **Providers**: `/api/v1/providers/*`

## Testing

The app includes comprehensive unit and widget tests covering:
- **Model Tests**: User, Job, Location models
- **Provider Tests**: AuthProvider, JobProvider state management
- **Service Tests**: API service functionality
- **Widget Tests**: App initialization and navigation

### Run All Tests

```bash
flutter test
```

### Run with Coverage

```bash
flutter test --coverage

# View coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Run Specific Test File

```bash
flutter test test/models/user_test.dart
```

### Run Tests in Watch Mode

```bash
flutter test --watch
```

### Test Structure

```
test/
├── models/
│   ├── user_test.dart
│   ├── job_test.dart
│   └── location_test.dart
├── providers/
│   ├── auth_provider_test.dart
│   └── job_provider_test.dart
├── services/
│   └── api_service_test.dart
└── widgets/
    └── widget_test.dart
```

## Build for Production

### iOS

```bash
flutter build ios --release
# Then open Xcode to archive and submit to App Store
```

### Android

```bash
flutter build apk --release
# Or for app bundle (recommended for Play Store)
flutter build appbundle --release
```

## Troubleshooting

### Can't connect to API

- Check that the backend is running: `curl http://localhost:8000/health`
- Verify `baseUrl` in `api_service.dart` matches your setup
- For physical devices, ensure same WiFi network

### iOS build fails

```bash
cd ios
pod deintegrate
pod install
cd ..
flutter clean
flutter pub get
```

### Android build fails

```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Location not working

- Check permissions in Settings > App > HandyMan
- Ensure location services are enabled on device
- For iOS simulator: Features > Location > Custom Location

## Next Steps

- [ ] Add Google Maps integration for job locations
- [ ] Implement push notifications
- [ ] Add in-app messaging
- [ ] Payment processing integration
- [ ] Provider verification flow
- [ ] Job ratings and reviews
- [ ] Real-time job status updates via WebSockets

## License

Proprietary - All rights reserved
