# Quick Start Guide

## 🚀 Get Started in 5 Minutes

### 1. Prerequisites
- Install Flutter: https://flutter.dev/docs/get-started/install
- Create Firebase project: https://console.firebase.google.com/

### 2. Firebase Setup (2 minutes)
```
1. Create new Firebase project
2. Enable Email/Password authentication
3. Create Firestore database (production mode)
4. Enable Firebase Storage
5. Download google-services.json → place in android/app/
```

### 3. Run the App
```bash
cd rural_crime_reporter
flutter pub get
flutter run
```

That's it! 🎉

## 📱 Features

✅ Multi-language support (English, Hindi, Tamil, Telugu)
✅ User authentication (Register/Login/Reset Password)
✅ Report crimes with photos and GPS location
✅ Filter and view all crime reports
✅ Real-time updates with Firebase
✅ Simple and easy-to-use interface for rural users

## 🔑 Test Credentials

Register a new account or use:
- Email: test@example.com
- Password: test123

## 📂 File Structure

```
lib/
├── main.dart                    # Entry point
├── models/
│   └── crime_report.dart        # Data model
├── providers/                   # State management
│   ├── auth_provider.dart
│   ├── language_provider.dart
│   └── crime_provider.dart
├── screens/                     # UI screens
│   ├── splash_screen.dart
│   ├── language_selection_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   └── report_crime_screen.dart
├── utils/
│   └── app_localizations.dart   # Translations
└── widgets/
    └── crime_card.dart          # Custom widgets
```

## 🎨 Customization

### Change App Name
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
android:label="Your App Name"
```

### Add More Languages
Edit `lib/utils/app_localizations.dart` and add your translations

### Change Theme Colors
Edit `lib/main.dart`:
```dart
primarySwatch: Colors.blue,  // Change to your color
```

## 🔐 Security Rules

### Firestore Rules
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /crime_reports/{reportId} {
      allow read, create: if request.auth != null;
      allow update, delete: if request.auth != null;
    }
  }
}
```

### Storage Rules
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /crime_images/{imageId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## 📱 Build APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

## 🆘 Troubleshooting

**App won't start?**
```bash
flutter clean
flutter pub get
flutter run
```

**Firebase error?**
- Check google-services.json is in android/app/
- Enable Authentication and Firestore in Firebase Console

**Permission denied?**
- Enable location and camera permissions in device settings

## 📞 Support

For detailed instructions, see:
- `README.md` - Full documentation
- `SETUP_GUIDE.md` - Complete setup instructions

Happy coding! 🎉
