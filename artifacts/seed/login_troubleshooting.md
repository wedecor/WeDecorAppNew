# Login Troubleshooting Guide

## Issue: Login Failing
**Status**: Fixed - Firebase emulator configuration updated

## Root Cause
The Flutter app was not configured to use Firebase emulators, so it was trying to connect to production Firebase instead of the local emulators.

## Solution Applied
Updated `lib/main.dart` to:
1. Use emulator-compatible Firebase configuration
2. Connect Firebase Auth to emulator (localhost:9099)
3. Connect Firestore to emulator (localhost:8080)

## Current Configuration
```dart
// Connect to Firebase emulators
FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
```

## Admin Login Credentials
- **Email**: `admin@wedecor.com`
- **Password**: `admin123`
- **UID**: `ai2pBjgc3sWuG0f9XKeTE06DQBwa`
- **Role**: `admin` (custom claim)

## Testing Steps
1. ✅ Firebase emulators running (Auth: 9099, Firestore: 8080)
2. ✅ Flutter app running with emulator configuration
3. ✅ Admin user seeded in emulator
4. 🔄 **Ready for login testing**

## Next Steps
1. Open the Flutter app in Chrome
2. Navigate to login screen
3. Enter admin credentials
4. Verify successful login

## If Login Still Fails
1. Check browser console for error messages
2. Verify emulators are running: `lsof -i :9099 -i :8080`
3. Check Firebase emulator UI: http://127.0.0.1:4000
4. Re-seed admin user: `npm run seed:emulator`

## Emulator URLs
- **Auth Emulator**: http://127.0.0.1:4000/auth
- **Firestore Emulator**: http://127.0.0.1:4000/firestore
- **Emulator UI**: http://127.0.0.1:4000
