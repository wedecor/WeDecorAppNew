# Login Flow Documentation

## Overview
The login flow implements a clean architecture pattern with Riverpod 2.x state management and Firebase Auth integration.

## Architecture

### Domain Layer
- **User**: Core user entity with role-based access (admin/staff)
- **AuthFailure**: Comprehensive error handling with user-friendly messages

### Infrastructure Layer
- **FirebaseAuthRepo**: Firebase Auth integration with error mapping
- Handles authentication state changes and user data

### Application Layer
- **LoginController**: Riverpod state notifier managing login flow
- **AuthState**: Current user state management
- **LoginState**: Login process states (idle, submitting, success, failure)

### Presentation Layer
- **LoginScreen**: Material 3 styled login interface
- **LoginForm**: Form validation and user interaction

## State Management

### LoginController States
```dart
LoginState.idle()        // Initial state
LoginState.submitting()  // Login in progress
LoginState.success(user) // Login successful
LoginState.failure(error) // Login failed
```

### Validation Rules
- **Email**: Non-empty, RFC-compliant format
- **Password**: Non-empty, minimum 6 characters

## User Experience

### Visual Design
- Material 3 design system
- Clean, modern interface with card-based layout
- Responsive design with max-width constraint
- Elegant color scheme with proper contrast

### Error Handling
- Inline field validation with real-time feedback
- Snackbar notifications for authentication errors
- User-friendly error messages for different failure types

### Loading States
- Submit button shows loading spinner during authentication
- Form is disabled during submission to prevent double-submission

## Error Messages

| Error Type | User Message |
|------------|--------------|
| Wrong Password | "Incorrect email or password. Try again." |
| User Not Found | "No account found for that email." |
| Invalid Email | "Please enter a valid email address." |
| Network Error | "Network issue. Please retry." |
| Too Many Requests | "Too many attempts. Please try again later." |
| User Disabled | "This account has been disabled." |

## Testing

### Unit Tests
- LoginController state management
- Form validation logic
- Error handling scenarios

### Widget Tests
- Login screen rendering
- Form interaction
- Error state display

## Future Enhancements
- Remember me functionality
- Social login integration
- Password reset flow
- Two-factor authentication
- Biometric authentication
