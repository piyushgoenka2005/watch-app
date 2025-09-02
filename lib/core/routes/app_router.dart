import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:watch/core/constants/app_constants.dart';
import 'package:watch/screens/splash/splash_screen.dart';
import 'package:watch/screens/onboarding/onboarding_screen.dart';
import 'package:watch/screens/auth/signup_screen.dart';
import 'package:watch/screens/auth/signin_screen.dart';
import 'package:watch/screens/home/home_screen.dart';
import 'package:watch/screens/journal/journal_screen.dart';
import 'package:watch/screens/mood/mood_progress_screen.dart';
import 'package:watch/screens/interventions/interventions_screen.dart';
import 'package:watch/screens/activity/activity_log_screen.dart';
import 'package:watch/screens/settings/settings_screen.dart';
import 'package:watch/screens/about/about_screen.dart';
import 'package:watch/screens/profile/profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    routes: [
      GoRoute(
        path: AppConstants.splashRoute,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppConstants.onboardingRoute,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppConstants.signupRoute,
        name: 'signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppConstants.signinRoute,
        name: 'signin',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppConstants.homeRoute,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppConstants.journalRoute,
        name: 'journal',
        builder: (context, state) => const JournalScreen(),
      ),
      GoRoute(
        path: AppConstants.moodProgressRoute,
        name: 'mood-progress',
        builder: (context, state) => const MoodProgressScreen(),
      ),
      GoRoute(
        path: AppConstants.interventionsRoute,
        name: 'interventions',
        builder: (context, state) => const InterventionsScreen(),
      ),
      GoRoute(
        path: AppConstants.activityLogRoute,
        name: 'activity-log',
        builder: (context, state) => const ActivityLogScreen(),
      ),
      GoRoute(
        path: AppConstants.settingsRoute,
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppConstants.aboutRoute,
        name: 'about',
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: AppConstants.profileRoute,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppConstants.splashRoute),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
