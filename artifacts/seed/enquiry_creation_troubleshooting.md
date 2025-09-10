# Enquiry Creation Troubleshooting Guide

## Issue: Unable to Create New Enquiry
**Status**: Investigating and fixing

## Potential Root Causes

### 1. Authentication Issue
- **Problem**: User not properly authenticated
- **Check**: Verify user is logged in with admin credentials
- **Solution**: Ensure login is successful before creating enquiries

### 2. Missing Required Fields
- **Problem**: Some required fields might be empty or invalid
- **Required Fields**:
  - Customer Name
  - Customer Email
  - Customer Phone
  - Event Type
  - Event Date
  - Event Location
- **Solution**: Ensure all required fields are filled

### 3. Form Validation Issues
- **Problem**: Form validation might be failing
- **Check**: Look for validation error messages
- **Solution**: Fix validation errors

### 4. Firebase Connection Issues
- **Problem**: App not properly connected to emulators
- **Check**: Verify emulator connection
- **Solution**: Ensure Firebase emulators are running

## Debugging Steps

### Step 1: Check Authentication
1. Verify you're logged in as admin
2. Check browser console for auth errors
3. Verify user has proper permissions

### Step 2: Check Form Validation
1. Fill all required fields
2. Check for validation error messages
3. Ensure email format is valid
4. Ensure phone number is at least 10 digits

### Step 3: Check Console Errors
1. Open browser developer tools
2. Look for JavaScript errors
3. Check network tab for failed requests

### Step 4: Verify Emulator Connection
1. Check if emulators are running
2. Verify Firebase configuration
3. Test direct Firestore connection

## Quick Fixes

### Fix 1: Ensure Proper Login
- Login with admin credentials: `admin@wedecor.com` / `admin123`
- Verify you're redirected to admin dashboard

### Fix 2: Check Required Fields
- Customer Name: Required
- Email: Required, valid format
- Phone: Required, at least 10 digits
- Event Type: Required
- Event Date: Required
- Event Location: Required

### Fix 3: Restart App
- Stop Flutter app
- Restart with: `flutter run -d chrome --debug`
- Try creating enquiry again

## Current Status
- ✅ Firebase emulators running
- ✅ Admin user seeded
- ✅ App running with emulator config
- 🔄 **Testing enquiry creation**

## Next Steps
1. Try creating an enquiry with all required fields
2. Check browser console for specific error messages
3. Report any specific error messages for further debugging
