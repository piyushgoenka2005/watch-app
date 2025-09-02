import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';

class ErrorStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? actionText;
  final VoidCallback? onAction;
  final Color? iconColor;
  final bool showRetryButton;

  const ErrorStateWidget({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.error_outline,
    this.actionText,
    this.onAction,
    this.iconColor,
    this.showRetryButton = true,
  });

  // Predefined error states
  factory ErrorStateWidget.network({
    VoidCallback? onRetry,
    String? customMessage,
  }) {
    return ErrorStateWidget(
      title: 'Connection Error',
      message: customMessage ?? 'Unable to connect to the internet. Please check your connection and try again.',
      icon: Icons.wifi_off,
      iconColor: AppTheme.errorColor,
      actionText: 'Retry',
      onAction: onRetry,
    );
  }

  factory ErrorStateWidget.serverError({
    VoidCallback? onRetry,
    String? customMessage,
  }) {
    return ErrorStateWidget(
      title: 'Server Error',
      message: customMessage ?? 'Something went wrong on our end. Please try again later.',
      icon: Icons.dns,
      iconColor: AppTheme.errorColor,
      actionText: 'Retry',
      onAction: onRetry,
    );
  }

  factory ErrorStateWidget.notFound({
    VoidCallback? onGoBack,
    String? customMessage,
  }) {
    return ErrorStateWidget(
      title: 'Not Found',
      message: customMessage ?? 'The page or content you\'re looking for doesn\'t exist.',
      icon: Icons.search_off,
      iconColor: AppTheme.warningColor,
      actionText: 'Go Back',
      onAction: onGoBack,
      showRetryButton: false,
    );
  }

  factory ErrorStateWidget.unauthorized({
    VoidCallback? onSignIn,
    String? customMessage,
  }) {
    return ErrorStateWidget(
      title: 'Access Denied',
      message: customMessage ?? 'You need to sign in to access this content.',
      icon: Icons.lock_outline,
      iconColor: AppTheme.warningColor,
      actionText: 'Sign In',
      onAction: onSignIn,
      showRetryButton: false,
    );
  }

  factory ErrorStateWidget.timeout({
    VoidCallback? onRetry,
    String? customMessage,
  }) {
    return ErrorStateWidget(
      title: 'Request Timeout',
      message: customMessage ?? 'The request took too long to complete. Please try again.',
      icon: Icons.access_time,
      iconColor: AppTheme.warningColor,
      actionText: 'Retry',
      onAction: onRetry,
    );
  }

  factory ErrorStateWidget.permission({
    VoidCallback? onSettings,
    String? customMessage,
  }) {
    return ErrorStateWidget(
      title: 'Permission Required',
      message: customMessage ?? 'This feature requires additional permissions to work properly.',
      icon: Icons.security,
      iconColor: AppTheme.accentColor,
      actionText: 'Settings',
      onAction: onSettings,
      showRetryButton: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: (iconColor ?? AppTheme.errorColor).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 40,
                color: iconColor ?? AppTheme.errorColor,
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Error Title
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 12),
            
            // Error Message
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 32),
            
            // Action Buttons
            if (onAction != null) ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onAction,
                  icon: Icon(_getActionIcon()),
                  label: Text(actionText ?? 'Try Again'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ] else if (showRetryButton) ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Default retry action - could trigger a callback or refresh
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Retrying...'),
                        backgroundColor: AppTheme.primaryColor,
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
            
            // Secondary Action (Go Back)
            if (onAction != null && showRetryButton) ...[
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.of(context).maybePop();
                },
                child: const Text('Go Back'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getActionIcon() {
    if (actionText?.toLowerCase().contains('retry') == true) {
      return Icons.refresh;
    } else if (actionText?.toLowerCase().contains('sign') == true) {
      return Icons.login;
    } else if (actionText?.toLowerCase().contains('settings') == true) {
      return Icons.settings;
    } else if (actionText?.toLowerCase().contains('back') == true) {
      return Icons.arrow_back;
    }
    return Icons.arrow_forward;
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final String? actionText;
  final VoidCallback? onAction;
  final Color? iconColor;
  final Widget? customContent;

  const EmptyStateWidget({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.actionText,
    this.onAction,
    this.iconColor,
    this.customContent,
  });

  // Predefined empty states
  factory EmptyStateWidget.noData({
    required String dataType,
    VoidCallback? onRefresh,
    String? customMessage,
  }) {
    return EmptyStateWidget(
      title: 'No $dataType Found',
      message: customMessage ?? 'There are no $dataType to display at the moment.',
      icon: Icons.inbox_outlined,
      iconColor: AppTheme.textLight,
      actionText: 'Refresh',
      onAction: onRefresh,
    );
  }

  factory EmptyStateWidget.noResults({
    String? searchTerm,
    VoidCallback? onClearSearch,
  }) {
    return EmptyStateWidget(
      title: 'No Results Found',
      message: searchTerm != null 
          ? 'No results found for "$searchTerm". Try adjusting your search.'
          : 'No results match your current filters.',
      icon: Icons.search_off,
      iconColor: AppTheme.textLight,
      actionText: searchTerm != null ? 'Clear Search' : 'Clear Filters',
      onAction: onClearSearch,
    );
  }

  factory EmptyStateWidget.noJournalEntries({
    VoidCallback? onCreateEntry,
  }) {
    return EmptyStateWidget(
      title: 'No Journal Entries',
      message: 'Start your mental wellness journey by writing your first journal entry.',
      icon: Icons.book_outlined,
      iconColor: AppTheme.primaryColor,
      actionText: 'Write First Entry',
      onAction: onCreateEntry,
    );
  }

  factory EmptyStateWidget.noActivities({
    VoidCallback? onAddActivity,
  }) {
    return EmptyStateWidget(
      title: 'No Activities Logged',
      message: 'Track your daily activities to gain insights into your wellness patterns.',
      icon: Icons.event_note_outlined,
      iconColor: AppTheme.secondaryColor,
      actionText: 'Log Activity',
      onAction: onAddActivity,
    );
  }

  factory EmptyStateWidget.noMoodData({
    VoidCallback? onLogMood,
  }) {
    return EmptyStateWidget(
      title: 'No Mood Data',
      message: 'Start tracking your mood to see patterns and progress over time.',
      icon: Icons.mood_outlined,
      iconColor: AppTheme.accentColor,
      actionText: 'Log Mood',
      onAction: onLogMood,
    );
  }

  factory EmptyStateWidget.comingSoon({
    required String feature,
    String? customMessage,
  }) {
    return EmptyStateWidget(
      title: '$feature Coming Soon',
      message: customMessage ?? 'This feature is currently in development and will be available in a future update.',
      icon: Icons.construction,
      iconColor: AppTheme.warningColor,
      actionText: null,
      onAction: null,
    );
  }

  factory EmptyStateWidget.maintenance({
    VoidCallback? onRetry,
  }) {
    return EmptyStateWidget(
      title: 'Under Maintenance',
      message: 'This feature is temporarily unavailable while we make improvements.',
      icon: Icons.build,
      iconColor: AppTheme.warningColor,
      actionText: 'Check Again',
      onAction: onRetry,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Empty State Icon
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: (iconColor ?? AppTheme.textLight).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 50,
                color: iconColor ?? AppTheme.textLight,
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Empty State Title
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 12),
            
            // Empty State Message
            Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 24),
            
            // Custom Content
            if (customContent != null) ...[
              customContent!,
              const SizedBox(height: 24),
            ],
            
            // Action Button
            if (onAction != null && actionText != null) ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onAction,
                  icon: Icon(_getActionIcon()),
                  label: Text(actionText!),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getActionIcon() {
    if (actionText?.toLowerCase().contains('create') == true || 
        actionText?.toLowerCase().contains('add') == true ||
        actionText?.toLowerCase().contains('write') == true ||
        actionText?.toLowerCase().contains('log') == true) {
      return Icons.add;
    } else if (actionText?.toLowerCase().contains('refresh') == true ||
               actionText?.toLowerCase().contains('retry') == true ||
               actionText?.toLowerCase().contains('check') == true) {
      return Icons.refresh;
    } else if (actionText?.toLowerCase().contains('clear') == true) {
      return Icons.clear;
    }
    return Icons.arrow_forward;
  }
}

// Loading State Widget (bonus)
class LoadingStateWidget extends StatelessWidget {
  final String? message;
  final bool showMessage;

  const LoadingStateWidget({
    super.key,
    this.message,
    this.showMessage = true,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
          ),
          
          if (showMessage) ...[
            const SizedBox(height: 24),
            Text(
              message ?? 'Loading...',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
