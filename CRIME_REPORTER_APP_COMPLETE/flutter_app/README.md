# Rural Crime Reporter App

A Flutter-based crime reporting application designed for rural areas with multi-language support and easy-to-use interface.

## Features

### 1. Authentication
- User Registration with email and password
- Secure login using Firebase Authentication
- Password reset functionality
- User profile management

### 2. Multi-Language Support
- English
- Hindi (हिन्दी)
- Tamil (தமிழ்)
- Telugu (తెలుగు)
- Easy language switching from settings

### 3. Crime Reporting
- Report various types of crimes:
  - Theft
  - Accident
  - Harassment
  - Violence
  - Property Damage
  - Missing Person
  - Other
- Add photo evidence using camera
- GPS location tracking
- Optional victim information
- Detailed description support

### 4. Home Screen
- View all reported crimes
- Filter by crime type
- Real-time updates
- Pull-to-refresh functionality
- Beautiful card-based UI

### 5. Admin Features
- All reports stored in Firebase Firestore
- Admin can view, update, and manage reports
- Status tracking (Pending, Investigating, Resolved)

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0 or higher)
- Android Studio / Xcode
- Firebase account

### Firebase Setup

1. **Create Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Click "Add project"
   - Follow the setup wizard

2. **Add Android App**
   - Click on Android icon
   - Package name: `com.example.rural_crime_reporter`
   - Download `google-services.json`
   - Place it in `android/app/` directory

3. **Add iOS App** (Optional)
   - Click on iOS icon
   - Bundle ID: `com.example.ruralCrimeReporter`
   - Download `GoogleService-Info.plist`
   - Add to iOS project in Xcode

4. **Enable Firebase Services**
   - **Authentication**: Enable Email/Password sign-in method
   - **Firestore Database**: Create database in production mode
   - **Storage**: Enable Firebase Storage for images

5. **Firestore Security Rules**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    // Crime reports collection
    match /crime_reports/{reportId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null &&
        (resource.data.reportedBy == request.auth.uid ||
         get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin');
    }
  }
}
```

6. **Storage Rules**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /crime_images/{imageId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null &&
                     request.resource.size < 5 * 1024 * 1024 &&
                     request.resource.contentType.matches('image/.*');
    }
  }
}
```

### Installation

1. **Clone the repository**
```bash
cd rural_crime_reporter
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure Firebase**
   - Place `google-services.json` in `android/app/`
   - For iOS: Place `GoogleService-Info.plist` in `ios/Runner/`

4. **Run the app**
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── crime_report.dart     # Crime report model
├── providers/
│   ├── auth_provider.dart    # Authentication logic
│   ├── language_provider.dart # Language management
│   └── crime_provider.dart   # Crime reporting logic
├── screens/
│   ├── splash_screen.dart
│   ├── language_selection_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   └── report_crime_screen.dart
├── utils/
│   └── app_localizations.dart # Multi-language support
└── widgets/
    └── crime_card.dart        # Crime display card
```

## Usage

### For Users

1. **First Time Setup**
   - Select your preferred language
   - Register with email and password
   - Login to access the app

2. **Reporting a Crime**
   - Tap on "Report Crime" button
   - Select crime type
   - Enter description and location
   - Optionally add photo and victim details
   - Use GPS to capture exact location
   - Submit report

3. **Viewing Reports**
   - All reports are displayed on home screen
   - Filter by crime type
   - Pull down to refresh

### For Admins

1. **Firebase Console**
   - Login to Firebase Console
   - Navigate to Firestore Database
   - View all reports in `crime_reports` collection

2. **Update Report Status**
   - Open a document in Firestore
   - Update `status` field to:
     - `Pending`
     - `Investigating`
     - `Resolved`

3. **Create Admin User**
   - Go to `users` collection
   - Find user document
   - Add field: `role: "admin"`

## Technologies Used

- **Flutter** - Cross-platform mobile framework
- **Firebase Auth** - User authentication
- **Cloud Firestore** - Real-time database
- **Firebase Storage** - Image storage
- **Provider** - State management
- **Geolocator** - GPS location
- **Image Picker** - Camera integration

## Permissions

### Android
- Internet access
- Camera access
- Location access (GPS)
- Storage access (for photos)

### iOS
Add to `Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to capture crime scene photos</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to accurately report crime location</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to select images</string>
```

## Building for Production

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## Future Enhancements

- Push notifications for report updates
- Admin mobile app
- Voice-based reporting
- Offline support
- Map view for crime locations
- Analytics dashboard
- Export reports to PDF
- Integration with local police systems

## Support

For issues and feature requests, please contact the development team.

## License

This project is licensed for use in rural crime reporting initiatives.
