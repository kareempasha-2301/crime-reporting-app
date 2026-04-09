# Rural Crime Reporter - Complete Setup Guide

This guide will help you set up and run the Rural Crime Reporter app from scratch.

## Step-by-Step Setup

### Step 1: Install Flutter

1. Download Flutter SDK from https://flutter.dev/docs/get-started/install
2. Extract the zip file
3. Add Flutter to your PATH
4. Verify installation:
```bash
flutter doctor
```

### Step 2: Setup Firebase

#### Create Firebase Project

1. Go to https://console.firebase.google.com/
2. Click "Add project"
3. Enter project name: "Rural Crime Reporter"
4. Disable Google Analytics (optional)
5. Click "Create project"

#### Setup Authentication

1. In Firebase Console, go to "Authentication"
2. Click "Get Started"
3. Click on "Email/Password" provider
4. Enable "Email/Password"
5. Click "Save"

#### Setup Firestore Database

1. In Firebase Console, go to "Firestore Database"
2. Click "Create database"
3. Select "Start in production mode"
4. Choose location closest to your users
5. Click "Enable"

6. Go to "Rules" tab and update rules:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    match /crime_reports/{reportId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update: if request.auth != null;
      allow delete: if request.auth != null && resource.data.reportedBy == request.auth.uid;
    }
  }
}
```

#### Setup Storage

1. In Firebase Console, go to "Storage"
2. Click "Get Started"
3. Start in production mode
4. Click "Next" and "Done"

5. Go to "Rules" tab and update rules:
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

### Step 3: Configure Android App

1. In Firebase Console, click on "Project Overview"
2. Click on Android icon to add Android app
3. Register app:
   - **Android package name**: `com.example.rural_crime_reporter`
   - **App nickname**: Rural Crime Reporter
   - Click "Register app"

4. Download `google-services.json`
5. Place the file in: `android/app/google-services.json`

6. Click "Next" and "Continue to console"

### Step 4: Configure iOS App (Optional)

1. In Firebase Console, click on iOS icon
2. Register app:
   - **Bundle ID**: `com.example.ruralCrimeReporter`
   - **App nickname**: Rural Crime Reporter
   - Click "Register app"

3. Download `GoogleService-Info.plist`
4. Open `ios/Runner.xcworkspace` in Xcode
5. Drag and drop the plist file into the project

### Step 5: Install Dependencies

```bash
cd rural_crime_reporter
flutter pub get
```

### Step 6: Run the App

For Android:
```bash
flutter run
```

For iOS:
```bash
flutter run -d ios
```

## Testing the App

### Test User Registration

1. Launch the app
2. Select language (English, Hindi, Tamil, or Telugu)
3. Click "Sign Up"
4. Enter:
   - Name: Test User
   - Email: test@example.com
   - Phone: 1234567890
   - Password: test123
5. Click "Register"

### Test Crime Reporting

1. After login, you'll see the home screen
2. Click "Report Crime" button
3. Fill in the form:
   - Crime Type: Select from dropdown
   - Description: Enter details
   - Location: Enter or use GPS
   - Add photo (optional)
4. Click "Submit Report"
5. Report should appear on home screen

### Test Filtering

1. On home screen, use filter chips at top
2. Click different crime types to filter
3. Click "All" to see all reports

## Admin Setup

### Create Admin User

1. Go to Firebase Console
2. Navigate to Firestore Database
3. Find the `users` collection
4. Click on a user document
5. Add a new field:
   - Field: `role`
   - Type: `string`
   - Value: `admin`
6. Save

### Manage Crime Reports

1. Go to Firestore Database
2. Navigate to `crime_reports` collection
3. View all reports
4. To update a report:
   - Click on a report document
   - Update the `status` field to:
     - `Pending`
     - `Investigating`
     - `Resolved`
   - Save changes

## Building APK for Distribution

### Debug APK (for testing)
```bash
flutter build apk --debug
```
APK location: `build/app/outputs/flutter-apk/app-debug.apk`

### Release APK (for production)
```bash
flutter build apk --release
```
APK location: `build/app/outputs/flutter-apk/app-release.apk`

### App Bundle (for Google Play Store)
```bash
flutter build appbundle --release
```
Bundle location: `build/app/outputs/bundle/release/app-release.aab`

## Common Issues and Solutions

### Issue 1: Firebase not initialized
**Solution**: Make sure `google-services.json` is in `android/app/` directory

### Issue 2: Location permission denied
**Solution**:
- Go to device Settings > Apps > Crime Reporter > Permissions
- Enable Location permission

### Issue 3: Camera not working
**Solution**:
- Go to device Settings > Apps > Crime Reporter > Permissions
- Enable Camera permission

### Issue 4: Build failed
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

### Issue 5: Firestore permission denied
**Solution**: Check Firestore rules and make sure user is authenticated

## Device Permissions

The app requires these permissions:

### Android
- Internet access (automatic)
- Camera access (requested at runtime)
- Location access (requested at runtime)
- Storage access (requested at runtime)

### iOS
Add these to `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to capture crime scene photos</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to report crime location accurately</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need photo library access to select images</string>
```

## Production Checklist

Before deploying to production:

- [ ] Update app package name
- [ ] Configure Firebase for production
- [ ] Update Firestore security rules
- [ ] Update Storage security rules
- [ ] Add proper app icons
- [ ] Test all features thoroughly
- [ ] Enable Firebase Analytics
- [ ] Setup crash reporting
- [ ] Create privacy policy
- [ ] Test on multiple devices
- [ ] Setup backup and recovery

## Support

For technical support or questions:
- Check the README.md file
- Review Firebase documentation
- Contact the development team

## Next Steps

After successful setup:
1. Customize app colors and branding
2. Add more languages if needed
3. Integrate with local police systems
4. Add push notifications
5. Create admin web dashboard
6. Enable offline mode
7. Add analytics tracking

Good luck with your Rural Crime Reporter app!
