class AppConstants {
  // App Info
  static const String appName = 'MindWatch';
  static const String appVersion = '1.0.0';
  
  // Timing Constants
  static const int splashScreenDuration = 3; // seconds
  static const int animationDuration = 300; // milliseconds
  
  // Storage Keys
  static const String isFirstTimeKey = 'is_first_time';
  static const String userOnboardedKey = 'user_onboarded';
  static const String userDataKey = 'user_data';
  
  // Asset Paths
  static const String logoPath = 'assets/images/logo.png';
  static const String iconPath = 'assets/icons/app_icon.png';
  
  // Routes
  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String signupRoute = '/signup';
  static const String signinRoute = '/signin';
  static const String homeRoute = '/home';
  static const String journalRoute = '/journal';
  static const String moodProgressRoute = '/mood-progress';
  static const String interventionsRoute = '/interventions';
  static const String activityLogRoute = '/activity-log';
  static const String settingsRoute = '/settings';
  static const String aboutRoute = '/about';
  static const String profileRoute = '/profile';
}
