# MindWatch App Structure

## Overview
Professional Flutter app structure for the MindWatch mental health support application.

## Directory Structure

```
lib/
├── core/                    # Core app functionality
│   ├── constants/          # App-wide constants
│   │   └── app_constants.dart
│   ├── theme/              # App theme and styling
│   │   └── app_theme.dart
│   └── routes/             # Navigation and routing
│       └── app_router.dart
├── screens/                # App screens
│   ├── splash/             # Splash screen
│   │   └── splash_screen.dart
│   ├── onboarding/         # Onboarding flow
│   │   └── onboarding_screen.dart
│   └── home/               # Home screen
│       └── home_screen.dart
├── widgets/                # Reusable widgets
│   └── common/             # Common widgets
└── main.dart               # App entry point
```

## Features Implemented

### ✅ Splash Screen
- Professional loading screen with animated logo
- Spinner animation
- Auto-routing to onboarding or home based on first-time user status
- 3-second display duration

### ✅ Navigation
- GoRouter for type-safe navigation
- Route constants for maintainability
- Error handling for invalid routes

### ✅ Theme System
- Mental health-focused color scheme (calming blues and greens)
- Professional typography
- Consistent spacing and sizing
- Material 3 design system

### ✅ State Management Ready
- Provider setup for state management
- SharedPreferences for local storage
- Professional file organization

## Key Components

### AppConstants
- Centralized constants for timing, routes, storage keys
- Asset paths management
- App metadata

### AppTheme
- Calming color palette suitable for mental health apps
- Professional typography scale
- Consistent component styling
- Gradient definitions

### AppRouter
- Declarative routing with GoRouter
- Type-safe navigation
- Error page handling

## Next Steps
- Add more screens (journal, mood tracking, etc.)
- Implement authentication
- Add data models and services
- Integrate AI/ML components
- Add sensor data collection
