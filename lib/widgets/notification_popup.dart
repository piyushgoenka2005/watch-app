import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';

class NotificationPopup extends StatefulWidget {
  final NotificationData notification;
  final VoidCallback? onDismiss;
  final VoidCallback? onAction;
  final Duration? autoDismissDuration;

  const NotificationPopup({
    super.key,
    required this.notification,
    this.onDismiss,
    this.onAction,
    this.autoDismissDuration,
  });

  @override
  State<NotificationPopup> createState() => _NotificationPopupState();
}

class _NotificationPopupState extends State<NotificationPopup>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();

    // Auto dismiss if duration is provided
    if (widget.autoDismissDuration != null) {
      Future.delayed(widget.autoDismissDuration!, () {
        if (mounted) {
          _dismiss();
        }
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _dismiss() {
    _animationController.reverse().then((_) {
      widget.onDismiss?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: _buildNotificationContent(),
          ),
        );
      },
    );
  }

  Widget _buildNotificationContent() {
    switch (widget.notification.type) {
      case NotificationType.cbtPrompt:
        return _buildCBTPromptNotification();
      case NotificationType.moodCheckIn:
        return _buildMoodCheckInNotification();
      case NotificationType.journalReminder:
        return _buildJournalReminderNotification();
      case NotificationType.achievement:
        return _buildAchievementNotification();
      case NotificationType.intervention:
        return _buildInterventionNotification();
      case NotificationType.general:
        return _buildGeneralNotification();
    }
  }

  Widget _buildCBTPromptNotification() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppTheme.primaryColor.withValues(alpha: 0.1),
                AppTheme.secondaryColor.withValues(alpha: 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.psychology,
                        color: AppTheme.primaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CBT Micro-Prompt',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          Text(
                            'Mindful Moment',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _dismiss,
                      icon: const Icon(Icons.close, size: 20),
                      color: AppTheme.textLight,
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Content
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.primaryColor.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.notification.title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.notification.message,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Actions
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: _dismiss,
                        child: const Text('Later'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          widget.onAction?.call();
                          _dismiss();
                        },
                        child: const Text('Try Now'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoodCheckInNotification() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppTheme.accentColor.withValues(alpha: 0.1),
                AppTheme.accentColor.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.accentColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.mood,
                        color: AppTheme.accentColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.notification.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _dismiss,
                      icon: const Icon(Icons.close, size: 20),
                      color: AppTheme.textLight,
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                Text(
                  widget.notification.message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Quick Mood Selection
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildQuickMoodButton('😢', 'Sad', 1),
                    _buildQuickMoodButton('😐', 'Okay', 3),
                    _buildQuickMoodButton('😊', 'Good', 4),
                    _buildQuickMoodButton('😄', 'Great', 5),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickMoodButton(String emoji, String label, int mood) {
    return InkWell(
      onTap: () {
        // Handle mood selection
        widget.onAction?.call();
        _dismiss();
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJournalReminderNotification() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppTheme.secondaryColor.withValues(alpha: 0.1),
                AppTheme.secondaryColor.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.book,
                        color: AppTheme.secondaryColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.notification.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          Text(
                            widget.notification.message,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _dismiss,
                      icon: const Icon(Icons.close, size: 20),
                      color: AppTheme.textLight,
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: _dismiss,
                        child: const Text('Maybe Later'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          widget.onAction?.call();
                          _dismiss();
                        },
                        icon: const Icon(Icons.edit, size: 18),
                        label: const Text('Write'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAchievementNotification() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppTheme.successColor.withValues(alpha: 0.1),
                AppTheme.warningColor.withValues(alpha: 0.1),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Achievement Icon
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.successColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emoji_events,
                    color: AppTheme.successColor,
                    size: 32,
                  ),
                ),
                
                const SizedBox(height: 16),
                
                Text(
                  '🎉 ${widget.notification.title}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 8),
                
                Text(
                  widget.notification.message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 20),
                
                ElevatedButton(
                  onPressed: () {
                    widget.onAction?.call();
                    _dismiss();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successColor,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  child: const Text('View Progress'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInterventionNotification() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppTheme.warningColor.withValues(alpha: 0.1),
                AppTheme.warningColor.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.warningColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.self_improvement,
                        color: AppTheme.warningColor,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.notification.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          Text(
                            'Suggested for you',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _dismiss,
                      icon: const Icon(Icons.close, size: 20),
                      color: AppTheme.textLight,
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                Text(
                  widget.notification.message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: _dismiss,
                        child: const Text('Not Now'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          widget.onAction?.call();
                          _dismiss();
                        },
                        child: const Text('Start'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGeneralNotification() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.notification.icon ?? Icons.notifications,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.notification.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    Text(
                      widget.notification.message,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _dismiss,
                icon: const Icon(Icons.close, size: 20),
                color: AppTheme.textLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Notification Data Model
class NotificationData {
  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final IconData? icon;
  final DateTime timestamp;
  final Map<String, dynamic>? data;

  NotificationData({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    this.icon,
    DateTime? timestamp,
    this.data,
  }) : timestamp = timestamp ?? DateTime.now();

  // Factory constructors for different notification types
  factory NotificationData.cbtPrompt({
    required String title,
    required String message,
    Map<String, dynamic>? data,
  }) {
    return NotificationData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      type: NotificationType.cbtPrompt,
      icon: Icons.psychology,
      data: data,
    );
  }

  factory NotificationData.moodCheckIn() {
    return NotificationData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'How are you feeling?',
      message: 'Take a moment to check in with your mood.',
      type: NotificationType.moodCheckIn,
      icon: Icons.mood,
    );
  }

  factory NotificationData.journalReminder() {
    return NotificationData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Journal Time',
      message: 'Reflect on your day with a journal entry.',
      type: NotificationType.journalReminder,
      icon: Icons.book,
    );
  }

  factory NotificationData.achievement({
    required String title,
    required String message,
  }) {
    return NotificationData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      type: NotificationType.achievement,
      icon: Icons.emoji_events,
    );
  }

  factory NotificationData.intervention({
    required String title,
    required String message,
    Map<String, dynamic>? data,
  }) {
    return NotificationData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      type: NotificationType.intervention,
      icon: Icons.self_improvement,
      data: data,
    );
  }
}

enum NotificationType {
  cbtPrompt,
  moodCheckIn,
  journalReminder,
  achievement,
  intervention,
  general,
}

// Notification Service (for showing notifications)
class NotificationService {
  static void showCBTPrompt(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onAction,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => NotificationPopup(
        notification: NotificationData.cbtPrompt(
          title: title,
          message: message,
        ),
        onDismiss: () => Navigator.of(context).pop(),
        onAction: onAction,
        autoDismissDuration: const Duration(seconds: 10),
      ),
    );
  }

  static void showMoodCheckIn(
    BuildContext context, {
    VoidCallback? onAction,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => NotificationPopup(
        notification: NotificationData.moodCheckIn(),
        onDismiss: () => Navigator.of(context).pop(),
        onAction: onAction,
      ),
    );
  }

  static void showJournalReminder(
    BuildContext context, {
    VoidCallback? onAction,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => NotificationPopup(
        notification: NotificationData.journalReminder(),
        onDismiss: () => Navigator.of(context).pop(),
        onAction: onAction,
      ),
    );
  }

  static void showAchievement(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onAction,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => NotificationPopup(
        notification: NotificationData.achievement(
          title: title,
          message: message,
        ),
        onDismiss: () => Navigator.of(context).pop(),
        onAction: onAction,
        autoDismissDuration: const Duration(seconds: 5),
      ),
    );
  }

  static void showIntervention(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onAction,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => NotificationPopup(
        notification: NotificationData.intervention(
          title: title,
          message: message,
        ),
        onDismiss: () => Navigator.of(context).pop(),
        onAction: onAction,
      ),
    );
  }
}
