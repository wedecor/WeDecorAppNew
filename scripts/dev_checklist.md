# We Decor Enquiries - Development Checklist

## Pre-Development Setup
- [ ] Ensure Flutter 3.32.8+ and Dart 3.8.1+ are installed
- [ ] Run `flutter clean && flutter pub get` to ensure clean dependencies
- [ ] Run `dart fix --apply` to apply any automatic fixes
- [ ] Run `dart analyze` to check for 0 errors (warnings allowed if documented)
- [ ] Run `flutter test --reporter=expanded` to ensure all tests pass

## Before Each Commit
- [ ] `dart analyze` shows 0 errors
- [ ] `flutter test` passes 100% for added/affected tests
- [ ] App starts without runtime exceptions (`flutter run -d chrome` or Android)
- [ ] UX matches acceptance criteria
- [ ] Code follows project conventions

## Development Environment
- **Flutter Version**: 3.32.8 (stable)
- **Dart Version**: 3.8.1
- **Organization**: com.wedecor.enquiries
- **Project Name**: wedecor_enquiries

## Tech Stack
- Flutter with Material 3
- Riverpod 2.x for state management
- Firebase Auth & Firestore
- Modern design system

## Project Structure
```
lib/
├── features/
│   ├── auth/
│   │   ├── application/     # Riverpod controllers
│   │   ├── domain/          # Business logic & models
│   │   ├── infrastructure/  # Firebase repos
│   │   └── presentation/    # UI screens & widgets
│   └── enquiries/
├── shared/                  # Common utilities
└── main.dart
```

## Quality Gates
- No hardcoded dropdown data (use Firestore 'dropdowns' collection)
- All dropdowns sorted by 'order' field, only 'isActive: true' items
- Role-based access (Admin/Staff)
- Graceful error handling with user-friendly messages
- Tests for critical paths
