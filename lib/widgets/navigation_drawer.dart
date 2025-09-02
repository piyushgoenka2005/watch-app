import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:watch/core/constants/app_constants.dart';
import 'package:watch/core/theme/app_theme.dart';

class AppNavigationDrawer extends StatefulWidget {
  const AppNavigationDrawer({super.key});

  @override
  State<AppNavigationDrawer> createState() => _AppNavigationDrawerState();
}

class _AppNavigationDrawerState extends State<AppNavigationDrawer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: AnimatedBuilder(
        animation: _fadeAnimation,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppTheme.backgroundGradient,
              ),
              child: Column(
                children: [
                  // Header
                  _buildHeader(context),
                  
                  // Navigation Items
                  Expanded(
                    child: _buildNavigationItems(context),
                  ),
                  
                  // Footer
                  _buildFooter(context),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      child: Column(
        children: [
          // App Logo/Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.psychology,
              size: 40,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          
          // App Name
          Text(
            AppConstants.appName,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          
          // Tagline
          Text(
            'Mental Wellness Companion',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItems(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.path;
    
    final navigationItems = [
      NavigationItem(
        title: 'Home',
        subtitle: 'Dashboard & Overview',
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
        route: AppConstants.homeRoute,
        isActive: currentRoute == AppConstants.homeRoute,
      ),
      NavigationItem(
        title: 'Journal',
        subtitle: 'Write & Reflect',
        icon: Icons.book_outlined,
        activeIcon: Icons.book,
        route: AppConstants.journalRoute,
        isActive: currentRoute == AppConstants.journalRoute,
      ),
      NavigationItem(
        title: 'Interventions',
        subtitle: 'CBT & Exercises',
        icon: Icons.self_improvement_outlined,
        activeIcon: Icons.self_improvement,
        route: AppConstants.interventionsRoute,
        isActive: currentRoute == AppConstants.interventionsRoute,
      ),
      NavigationItem(
        title: 'Mood & Progress',
        subtitle: 'Track & Analyze',
        icon: Icons.trending_up_outlined,
        activeIcon: Icons.trending_up,
        route: AppConstants.moodProgressRoute,
        isActive: currentRoute == AppConstants.moodProgressRoute,
      ),
      NavigationItem(
        title: 'Activity Log',
        subtitle: 'Daily Activities',
        icon: Icons.assignment_outlined,
        activeIcon: Icons.assignment,
        route: AppConstants.activityLogRoute,
        isActive: currentRoute == AppConstants.activityLogRoute,
      ),
      NavigationItem(
        title: 'Settings',
        subtitle: 'Preferences & Privacy',
        icon: Icons.settings_outlined,
        activeIcon: Icons.settings,
        route: AppConstants.settingsRoute,
        isActive: currentRoute == AppConstants.settingsRoute,
      ),
      NavigationItem(
        title: 'About',
        subtitle: 'App Information',
        icon: Icons.info_outline,
        activeIcon: Icons.info,
        route: AppConstants.aboutRoute,
        isActive: currentRoute == AppConstants.aboutRoute,
      ),
    ];

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: navigationItems.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = navigationItems[index];
        return _buildNavigationItem(context, item);
      },
    );
  }

  Widget _buildNavigationItem(BuildContext context, NavigationItem item) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: item.isActive 
            ? AppTheme.primaryColor.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: item.isActive
            ? Border.all(color: AppTheme.primaryColor, width: 1)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _navigateToRoute(context, item.route),
          borderRadius: BorderRadius.circular(12),
          child: ListTile(
            leading: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: item.isActive
                    ? AppTheme.primaryColor.withValues(alpha: 0.2)
                    : AppTheme.textLight.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  item.isActive ? item.activeIcon : item.icon,
                  key: ValueKey(item.isActive),
                  color: item.isActive 
                      ? AppTheme.primaryColor 
                      : AppTheme.textSecondary,
                  size: 24,
                ),
              ),
            ),
            title: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: item.isActive ? FontWeight.w600 : FontWeight.normal,
                color: item.isActive 
                    ? AppTheme.primaryColor 
                    : AppTheme.textPrimary,
              ) ?? const TextStyle(),
              child: Text(item.title),
            ),
            subtitle: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: item.isActive 
                    ? AppTheme.primaryColor.withValues(alpha: 0.7)
                    : AppTheme.textSecondary,
              ) ?? const TextStyle(),
              child: Text(item.subtitle),
            ),
            trailing: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: item.isActive
                  ? Container(
                      key: const ValueKey('active'),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    )
                  : const SizedBox.shrink(key: ValueKey('inactive')),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Divider
          Divider(
            color: AppTheme.textLight.withValues(alpha: 0.3),
            height: 1,
          ),
          const SizedBox(height: 24),
          
          // User Profile Section
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                child: Icon(
                  Icons.person_outline,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome Back',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      'Continue your journey',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _navigateToRoute(context, AppConstants.profileRoute),
                icon: Icon(
                  Icons.arrow_forward_ios,
                  color: AppTheme.textSecondary,
                  size: 16,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Sign Out Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showSignOutDialog(context),
              icon: const Icon(Icons.logout, size: 18),
              label: const Text('Sign Out'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.errorColor,
                side: BorderSide(color: AppTheme.errorColor),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  void _navigateToRoute(BuildContext context, String route) {
    // Close drawer first
    Navigator.of(context).pop();
    
    // Navigate to route
    if (route.startsWith('/')) {
      context.go(route);
    }
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text(
          'Are you sure you want to sign out? You\'ll need to sign in again to access your data.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _handleSignOut(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  void _handleSignOut(BuildContext context) {
    // TODO: Implement sign out logic
    // Clear user data, tokens, etc.
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Signed out successfully'),
        backgroundColor: AppTheme.successColor,
      ),
    );
    
    // Navigate to splash/login
    context.go(AppConstants.splashRoute);
  }
}

class NavigationItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final IconData activeIcon;
  final String route;
  final bool isActive;

  const NavigationItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.activeIcon,
    required this.route,
    required this.isActive,
  });
}
