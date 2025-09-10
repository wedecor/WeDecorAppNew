# Role-Based Routing Documentation

## Overview
The app implements role-based routing with GoRouter, ensuring users are directed to appropriate screens based on their authentication status and role (Admin/Staff).

## Architecture

### Router Structure
- **GoRouter**: Declarative routing with redirects and guards
- **Role-based redirects**: Automatic routing based on user role
- **Route guards**: Protection for admin-only routes

### Route Definitions
```
/login  → LoginScreen (unauthenticated users)
/admin  → AdminHomeScreen (admin users only)
/staff  → StaffHomeScreen (staff users)
```

## Authentication Flow

### Login Process
1. User enters credentials on login screen
2. LoginController handles authentication
3. On success, user is redirected based on role:
   - Admin users → `/admin`
   - Staff users → `/staff`
4. On failure, user stays on login with error message

### Session Persistence
- AuthController manages current user state
- Firebase Auth handles session persistence
- Router redirects maintain authentication state

## Role-Based Access Control

### Admin Routes
- **Path**: `/admin`
- **Access**: Admin users only
- **Guard**: Redirects staff users to `/staff`
- **Features**: Full system access, user management, reports

### Staff Routes
- **Path**: `/staff`
- **Access**: Staff users only
- **Features**: Limited to own enquiries, assigned tasks

### Login Route
- **Path**: `/login`
- **Access**: Unauthenticated users only
- **Redirect**: Authenticated users redirected to role-appropriate home

## Navigation Guards

### Admin Route Guard
```dart
redirect: (context, state) {
  final authState = ref.read(authControllerProvider);
  
  if (authState?.isAdmin != true) {
    return '/staff'; // Redirect staff to staff home
  }
  return null;
}
```

### Global Redirect
```dart
redirect: (context, state) {
  final authState = ref.read(authControllerProvider);
  
  if (authState != null) {
    if (authState.isAdmin) {
      return '/admin';
    } else if (authState.isStaff) {
      return '/staff';
    }
  }
  
  return '/login';
}
```

## Home Screens

### Admin Home Screen
- **Welcome message**: "Welcome, Admin!"
- **Quick actions**: View all enquiries, manage dropdowns, reports, user management
- **Logout functionality**: Sign out and redirect to login

### Staff Home Screen
- **Welcome message**: "Welcome back!"
- **My tasks**: My enquiries, new enquiry, assigned to me, notifications
- **Logout functionality**: Sign out and redirect to login

## State Management

### AuthController
- Manages current user state
- Provides sign out functionality
- Refreshes user data when needed

### LoginController
- Handles login form state
- Manages authentication process
- Provides success/failure states

## Error Handling

### Authentication Errors
- Invalid credentials → Stay on login with error message
- Network errors → User-friendly error messages
- Session expired → Redirect to login

### Route Protection
- Unauthorized access → Redirect to appropriate home
- Invalid routes → Fallback to login or home

## Testing

### Unit Tests
- AuthController state management
- LoginController functionality
- Route guard logic

### Widget Tests
- Home screen rendering
- Navigation functionality
- Logout behavior

## Future Enhancements
- Deep linking support
- Route-based permissions
- Navigation history
- Breadcrumb navigation
- Route animations
