# Firebase Setup for Google Sign-In

## Prerequisites
- A Google account
- Android Studio (optional, for easier Firebase setup)

## Step 1: Create a Firebase Project

1. Go to the [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"** or select an existing project
3. Enter your project name (e.g., "METAIA Tailor")
4. Enable Google Analytics if you want (optional)
5. Click **"Create project"**

## Step 2: Add Android App to Firebase

1. In your Firebase project, click on the **Android icon** to add an Android app
2. Register your app with these details:
   - **Android package name**: `com.example.customer` (must match the applicationId in `android/app/build.gradle.kts`)
   - **App nickname**: METAIA Tailor (optional)
   - **Debug signing certificate SHA-1**: Get this by running:
     ```bash
     cd android
     ./gradlew signingReport
     ```
     Look for the SHA-1 under "Variant: debug" and copy it
3. Click **"Register app"**

## Step 3: Download google-services.json

1. Download the `google-services.json` file
2. **IMPORTANT**: Move it to `android/app/google-services.json` (replace the placeholder file)
3. The file should contain your actual Firebase project credentials

## Step 4: Enable Google Sign-In in Firebase

1. In the Firebase Console, go to **Authentication**
2. Click on the **"Sign-in method"** tab
3. Click on **Google** in the providers list
4. Toggle the **"Enable"** switch
5. Enter a project support email (your email)
6. Click **"Save"**

## Step 5: Get SHA-1 Certificate

For Google Sign-In to work, you need to add your SHA-1 certificate:

### For Debug Build (Development):
```bash
cd android
./gradlew signingReport
```
Copy the SHA-1 fingerprint under "Variant: debug"

### Add SHA-1 to Firebase:
1. Go to Firebase Console → Project Settings
2. Scroll down to "Your apps"
3. Click on your Android app
4. Scroll to "SHA certificate fingerprints"
5. Click **"Add fingerprint"**
6. Paste your SHA-1 and click **"Save"**

### For Release Build (Production):
You'll need to generate a release keystore and add its SHA-1 as well.

## Step 6: Test the Implementation

1. Make sure you replaced the placeholder `google-services.json` with your actual file
2. Run the app:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```
3. Try signing in with Google from either the Login or Signup screen

## Troubleshooting

### "PlatformException: sign_in_failed"
- Make sure SHA-1 certificate is added to Firebase
- Ensure the package name matches exactly
- Wait a few minutes after adding SHA-1 for Firebase to propagate changes

### "ApiException: 10"
- Google Sign-In is not properly configured
- Check that the `google-services.json` file is in the correct location
- Make sure you've enabled Google Sign-In in Firebase Console

### "FirebaseException: No such project"
- The `google-services.json` file is still the placeholder
- Download and replace with your actual Firebase configuration file

### Firebase initialization error
- Make sure you've replaced the placeholder `google-services.json`
- Run `flutter clean` and `flutter pub get`
- Rebuild the app completely

## Additional Configuration (Optional)

### For iOS Support:
1. In Firebase Console, add an iOS app
2. Download `GoogleService-Info.plist`
3. Add it to `ios/Runner/`
4. Update `ios/Runner/Info.plist` with required URL schemes

### For Web Support:
1. In Firebase Console, add a Web app
2. Copy the Firebase configuration
3. Add it to `web/index.html`

## Current Status

✅ Dependencies added to `pubspec.yaml`
✅ Google Sign-In service implemented in `lib/main.dart`
✅ Login screen connected to Google authentication
✅ Signup screen connected to Google authentication
✅ Android Gradle files configured
⚠️ **ACTION REQUIRED**: Replace `android/app/google-services.json` with your actual Firebase config file
⚠️ **ACTION REQUIRED**: Add SHA-1 certificate to Firebase Console

## Next Steps After Setup

Once Firebase is configured:
1. Test Google Sign-In on login screen
2. Test Google Sign-In on signup screen
3. Implement user profile management
4. Add Firebase Firestore for user data storage
5. Set up Firebase Cloud Messaging for notifications
