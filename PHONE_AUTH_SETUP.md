# Firebase Setup Instructions

## Firestore Security Rules

Go to Firebase Console → Firestore Database → Rules and set these rules:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      allow read: if request.auth != null;
    }
  }
}
```

## Phone Authentication Setup

1. Go to Firebase Console → Authentication → Sign-in method
2. Enable **Phone** authentication
3. Click on Phone and toggle it ON
4. Save

## Test Phone Numbers (Optional - for testing only)

For development, you can add test phone numbers:
1. Go to Authentication → Sign-in method → Phone
2. Scroll to "Phone numbers for testing"
3. Add: +91 1234567890 with OTP: 123456

## What Changed

### New Authentication Flow:
1. **Phone Number Login**: Users enter their phone number
2. **OTP Verification**: Firebase sends SMS with OTP code
3. **Profile Creation**: New users complete their profile with name/email
4. **Home Screen**: Shows personalized welcome with user name and phone

### Features:
- ✅ Real phone number authentication (like WhatsApp, Uber)
- ✅ Automatic user state management
- ✅ Profile completion for new users
- ✅ User data stored in Firestore
- ✅ Clean, modern UI
- ✅ Sign out functionality
- ✅ Shows user name and phone throughout the app

### Removed:
- ❌ Google Sign-In (replaced with phone auth)
- ❌ Email/password fields from login
- ❌ Complicated registration flows

### User Data Stored:
- Phone number
- Full name
- Email (optional)
- User ID
- Creation date

Now your app works like modern real-world apps (WhatsApp, Uber, Swiggy, etc.) with phone number authentication!
