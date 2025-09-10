# Enquiry Creation Debug Guide

## Current Issue
User is still unable to create enquiries despite:
- ✅ Firebase emulators running
- ✅ Admin user seeded
- ✅ Dropdown data seeded
- ✅ Flutter app running with emulator connection

## Debugging Steps

### 1. Check Authentication State
The enquiry creation requires the user to be authenticated. If the user is not logged in, it will fail with a permission denied error.

**To verify:**
1. Open browser developer tools (F12)
2. Go to Console tab
3. Look for authentication-related messages
4. Check if user is properly logged in

### 2. Check Form Validation
The enquiry form has several required fields that must be filled:
- Customer Name (required)
- Email (required, valid format)
- Phone (required, at least 10 digits)
- Event Type (required, must select from dropdown)
- Event Date (required)
- Event Location (required)

**To verify:**
1. Fill all required fields
2. Check for validation error messages
3. Ensure dropdown shows options

### 3. Check Console Errors
Look for specific error messages in the browser console that might indicate:
- Authentication failures
- Network errors
- Validation errors
- Firebase connection issues

### 4. Test Authentication Flow
1. **Login first**: Use admin credentials (admin@wedecor.com / admin123)
2. **Verify login**: Should see admin dashboard
3. **Navigate to enquiry creation**: Should be accessible
4. **Fill form**: All required fields must be filled
5. **Submit**: Should create enquiry successfully

## Common Issues and Solutions

### Issue 1: User Not Authenticated
**Symptoms**: Permission denied error
**Solution**: Login with admin credentials first

### Issue 2: Form Validation Failing
**Symptoms**: Form won't submit, validation errors
**Solution**: Fill all required fields properly

### Issue 3: Dropdown Options Not Loading
**Symptoms**: Dropdown shows "No options available"
**Solution**: Re-seed dropdown data with `npm run seed:dropdowns`

### Issue 4: Firebase Connection Issues
**Symptoms**: Network errors, connection timeouts
**Solution**: Restart emulators and app

## Quick Fix Commands
```bash
# Restart everything
pkill -f "firebase emulators"
pkill -f "flutter run"

# Start emulators
firebase emulators:start --only auth,firestore --project wedecor-enquiries

# Re-seed data
npm run seed:emulator
npm run seed:dropdowns

# Start app
flutter run -d chrome --debug
```

## Expected Behavior
1. **Login**: Should work with admin credentials
2. **Navigation**: Should redirect to admin dashboard
3. **Enquiry Creation**: Should show form with working dropdowns
4. **Form Submission**: Should create enquiry and show success message
5. **Enquiry List**: Should show newly created enquiry

## Next Steps
1. Try the debugging steps above
2. Check browser console for specific errors
3. Report any specific error messages found
4. Test the complete flow from login to enquiry creation
