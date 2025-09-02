import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';
import 'package:watch/widgets/navigation_drawer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  
  // Theme Settings
  ThemeMode _themeMode = ThemeMode.system;
  
  // Privacy Settings
  bool _sleepTracking = true;
  bool _stepsTracking = true;
  bool _locationTracking = false;
  bool _journalingCategories = true;
  bool _moodData = true;
  bool _activityData = true;
  
  // Notification Settings
  bool _notificationsEnabled = true;
  bool _journalReminders = true;
  bool _moodCheckIns = true;
  bool _interventionSuggestions = true;
  bool _weeklyReports = false;
  bool _achievementNotifications = true;
  
  // Data & Privacy
  bool _dataAnalytics = false;
  bool _crashReporting = true;
  bool _personalizedContent = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppNavigationDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              _buildAppBar(),
              
              // Settings Content
              Expanded(
                child: _buildSettingsContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            icon: const Icon(Icons.menu),
            color: AppTheme.textPrimary,
          ),
          const SizedBox(width: 8),
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => _showSearchSettings(),
            icon: const Icon(Icons.search),
            color: AppTheme.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Profile Section
          _buildUserProfileSection(),
          
          const SizedBox(height: 24),
          
          // Theme Settings
          _buildThemeSection(),
          
          const SizedBox(height: 24),
          
          // Privacy & Data
          _buildPrivacySection(),
          
          const SizedBox(height: 24),
          
          // Notifications
          _buildNotificationsSection(),
          
          const SizedBox(height: 24),
          
          // Data & Analytics
          _buildDataAnalyticsSection(),
          
          const SizedBox(height: 24),
          
          // Support & About
          _buildSupportSection(),
          
          const SizedBox(height: 24),
          
          // Account Actions
          _buildAccountActionsSection(),
          
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildUserProfileSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Profile',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.2),
                  child: Icon(
                    Icons.person,
                    size: 32,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'John Doe',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'john.doe@example.com',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Member since March 2024',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _showEditProfile(),
                  icon: const Icon(Icons.edit),
                  color: AppTheme.primaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.palette,
                  color: AppTheme.primaryColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Appearance',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildSettingItem(
              'Theme',
              'Choose your preferred theme',
              Icons.brightness_6,
              trailing: DropdownButton<ThemeMode>(
                value: _themeMode,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(
                    value: ThemeMode.system,
                    child: Text('System Default'),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.light,
                    child: Text('Light'),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.dark,
                    child: Text('Dark'),
                  ),
                ],
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    setState(() {
                      _themeMode = value;
                    });
                    _showThemeChangeDialog(value);
                  }
                },
              ),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Color Scheme',
              'Customize app colors',
              Icons.color_lens,
              onTap: () => _showColorSchemeDialog(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Font Size',
              'Adjust text size for better readability',
              Icons.text_fields,
              onTap: () => _showFontSizeDialog(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.privacy_tip,
                  color: AppTheme.warningColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Privacy & Data',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildPrivacyToggle(
              'Sleep Tracking',
              'Allow app to track sleep patterns',
              Icons.bedtime,
              _sleepTracking,
              (value) => setState(() => _sleepTracking = value),
            ),
            
            _buildPrivacyToggle(
              'Steps Tracking',
              'Monitor daily step count',
              Icons.directions_walk,
              _stepsTracking,
              (value) => setState(() => _stepsTracking = value),
            ),
            
            _buildPrivacyToggle(
              'Location Services',
              'Use location for activity context',
              Icons.location_on,
              _locationTracking,
              (value) => setState(() => _locationTracking = value),
            ),
            
            _buildPrivacyToggle(
              'Journaling Categories',
              'Analyze journal entries for insights',
              Icons.book,
              _journalingCategories,
              (value) => setState(() => _journalingCategories = value),
            ),
            
            _buildPrivacyToggle(
              'Mood Data',
              'Store and analyze mood patterns',
              Icons.mood,
              _moodData,
              (value) => setState(() => _moodData = value),
            ),
            
            _buildPrivacyToggle(
              'Activity Data',
              'Track and analyze daily activities',
              Icons.event_note,
              _activityData,
              (value) => setState(() => _activityData = value),
            ),
            
            const SizedBox(height: 16),
            
            _buildSettingItem(
              'Data Export',
              'Download your personal data',
              Icons.download,
              onTap: () => _showDataExportDialog(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Privacy Policy',
              'Read our privacy policy',
              Icons.policy,
              onTap: () => _showPrivacyPolicy(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications,
                  color: AppTheme.accentColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Notifications',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildNotificationToggle(
              'Enable Notifications',
              'Receive app notifications',
              Icons.notifications_active,
              _notificationsEnabled,
              (value) => setState(() {
                _notificationsEnabled = value;
                if (!value) {
                  // Disable all other notifications
                  _journalReminders = false;
                  _moodCheckIns = false;
                  _interventionSuggestions = false;
                  _weeklyReports = false;
                  _achievementNotifications = false;
                }
              }),
            ),
            
            if (_notificationsEnabled) ...[
              const SizedBox(height: 8),
              
              _buildNotificationToggle(
                'Journal Reminders',
                'Daily reminders to write in your journal',
                Icons.book,
                _journalReminders,
                (value) => setState(() => _journalReminders = value),
                isSubSetting: true,
              ),
              
              _buildNotificationToggle(
                'Mood Check-ins',
                'Periodic mood assessment reminders',
                Icons.mood,
                _moodCheckIns,
                (value) => setState(() => _moodCheckIns = value),
                isSubSetting: true,
              ),
              
              _buildNotificationToggle(
                'Intervention Suggestions',
                'Personalized CBT exercise recommendations',
                Icons.psychology,
                _interventionSuggestions,
                (value) => setState(() => _interventionSuggestions = value),
                isSubSetting: true,
              ),
              
              _buildNotificationToggle(
                'Weekly Reports',
                'Summary of your weekly progress',
                Icons.analytics,
                _weeklyReports,
                (value) => setState(() => _weeklyReports = value),
                isSubSetting: true,
              ),
              
              _buildNotificationToggle(
                'Achievement Notifications',
                'Celebrate milestones and streaks',
                Icons.emoji_events,
                _achievementNotifications,
                (value) => setState(() => _achievementNotifications = value),
                isSubSetting: true,
              ),
            ],
            
            const SizedBox(height: 16),
            
            _buildSettingItem(
              'Notification Schedule',
              'Customize notification timing',
              Icons.schedule,
              onTap: () => _showNotificationScheduleDialog(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataAnalyticsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.analytics,
                  color: AppTheme.successColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Data & Analytics',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildPrivacyToggle(
              'Usage Analytics',
              'Help improve the app with anonymous usage data',
              Icons.bar_chart,
              _dataAnalytics,
              (value) => setState(() => _dataAnalytics = value),
            ),
            
            _buildPrivacyToggle(
              'Crash Reporting',
              'Automatically report app crashes',
              Icons.bug_report,
              _crashReporting,
              (value) => setState(() => _crashReporting = value),
            ),
            
            _buildPrivacyToggle(
              'Personalized Content',
              'Customize content based on your usage',
              Icons.person,
              _personalizedContent,
              (value) => setState(() => _personalizedContent = value),
            ),
            
            const SizedBox(height: 16),
            
            _buildSettingItem(
              'Data Usage',
              'View detailed data usage statistics',
              Icons.data_usage,
              onTap: () => _showDataUsageDialog(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.help,
                  color: AppTheme.secondaryColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Support & About',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildSettingItem(
              'Help Center',
              'Get help and find answers',
              Icons.help_center,
              onTap: () => _showHelpCenter(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Contact Support',
              'Get in touch with our support team',
              Icons.support_agent,
              onTap: () => _showContactSupport(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Rate the App',
              'Share your feedback on the app store',
              Icons.star_rate,
              onTap: () => _showRateApp(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'About MindWatch',
              'App version and information',
              Icons.info,
              onTap: () => _showAboutDialog(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountActionsSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.account_circle,
                  color: AppTheme.errorColor,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  'Account',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildSettingItem(
              'Change Password',
              'Update your account password',
              Icons.lock,
              onTap: () => _showChangePassword(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Delete Account',
              'Permanently delete your account and data',
              Icons.delete_forever,
              textColor: AppTheme.errorColor,
              onTap: () => _showDeleteAccountDialog(),
            ),
            
            const SizedBox(height: 12),
            
            _buildSettingItem(
              'Sign Out',
              'Sign out of your account',
              Icons.logout,
              textColor: AppTheme.warningColor,
              onTap: () => _showSignOutDialog(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    String title,
    String subtitle,
    IconData icon, {
    Widget? trailing,
    VoidCallback? onTap,
    Color? textColor,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(
              icon,
              color: textColor ?? AppTheme.textSecondary,
              size: 20,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: textColor ?? AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else if (onTap != null)
              Icon(
                Icons.chevron_right,
                color: AppTheme.textLight,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacyToggle(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppTheme.textSecondary,
            size: 20,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppTheme.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationToggle(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged, {
    bool isSubSetting = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        left: isSubSetting ? 20 : 0,
        top: 8,
        bottom: 8,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: value ? AppTheme.accentColor : AppTheme.textLight,
            size: 20,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: value ? AppTheme.textPrimary : AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: _notificationsEnabled ? onChanged : null,
            activeThumbColor: AppTheme.accentColor,
          ),
        ],
      ),
    );
  }

  void _showEditProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
              initialValue: 'John Doe',
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              initialValue: 'john.doe@example.com',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile updated successfully!'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showThemeChangeDialog(ThemeMode mode) {
    final modeNames = {
      ThemeMode.system: 'System Default',
      ThemeMode.light: 'Light',
      ThemeMode.dark: 'Dark',
    };
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Theme changed to ${modeNames[mode]}'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }

  void _showColorSchemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Color Scheme'),
        content: const Text('Color scheme customization will be available in a future update.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showFontSizeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Font Size'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Small'),
              leading: Radio<String>(
                value: 'small',
                groupValue: 'medium',
                onChanged: (value) {},
              ),
            ),
            ListTile(
              title: const Text('Medium'),
              leading: Radio<String>(
                value: 'medium',
                groupValue: 'medium',
                onChanged: (value) {},
              ),
            ),
            ListTile(
              title: const Text('Large'),
              leading: Radio<String>(
                value: 'large',
                groupValue: 'medium',
                onChanged: (value) {},
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  void _showDataExportDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Data'),
        content: const Text('Export your personal data in JSON or CSV format. This includes your journal entries, mood data, and activity logs.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Data export started. You\'ll receive an email when ready.'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Export'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicy() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'MindWatch Privacy Policy\n\n'
            'We take your privacy seriously. This app processes your data locally on your device whenever possible.\n\n'
            'Data Collection:\n'
            '• Journal entries and mood data\n'
            '• Activity logs and progress metrics\n'
            '• Usage analytics (if enabled)\n\n'
            'Data Usage:\n'
            '• Provide personalized insights\n'
            '• Generate progress reports\n'
            '• Improve app functionality\n\n'
            'Data Sharing:\n'
            'We do not sell or share your personal data with third parties without your explicit consent.\n\n'
            'For the complete privacy policy, visit our website.',
            style: TextStyle(fontSize: 14),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showNotificationScheduleDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notification Schedule'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Journal Reminder'),
              subtitle: const Text('Daily at 8:00 PM'),
              trailing: const Icon(Icons.edit),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Mood Check-in'),
              subtitle: const Text('3 times daily'),
              trailing: const Icon(Icons.edit),
              onTap: () {},
            ),
            ListTile(
              title: const Text('Weekly Report'),
              subtitle: const Text('Sundays at 6:00 PM'),
              trailing: const Icon(Icons.edit),
              onTap: () {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showDataUsageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Data Usage'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Storage Usage:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Journal Entries: 2.3 MB'),
            const Text('Mood Data: 0.8 MB'),
            const Text('Activity Logs: 1.5 MB'),
            const Text('Images: 12.7 MB'),
            const SizedBox(height: 16),
            const Text('Total: 17.3 MB', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Show detailed data management options
            },
            child: const Text('Manage'),
          ),
        ],
      ),
    );
  }

  void _showHelpCenter() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Help Center'),
        content: const Text('Access our comprehensive help center with tutorials, FAQs, and troubleshooting guides.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Visit Help Center'),
          ),
        ],
      ),
    );
  }

  void _showContactSupport() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Contact Support'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Get help from our support team:'),
            const SizedBox(height: 16),
            const Text('📧 support@mindwatch.app'),
            const Text('📞 1-800-MINDWATCH'),
            const Text('💬 Live chat available 9 AM - 5 PM EST'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Send Email'),
          ),
        ],
      ),
    );
  }

  void _showRateApp() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rate MindWatch'),
        content: const Text('Enjoying MindWatch? Please take a moment to rate us on the app store. Your feedback helps us improve!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Maybe Later'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Thank you for your feedback!'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Rate Now'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'MindWatch',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(
          Icons.psychology,
          color: Colors.white,
          size: 32,
        ),
      ),
      children: [
        const Text('A proactive AI system for mental health support.'),
        const SizedBox(height: 16),
        const Text('Built with Flutter and love ❤️'),
        const SizedBox(height: 8),
        const Text('© 2024 MindWatch Team'),
      ],
    );
  }

  void _showChangePassword() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Current Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'New Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Confirm New Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Password changed successfully!'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Change'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently lost.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );
  }

  void _showSignOutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement actual sign out
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Signed out successfully'),
                  backgroundColor: AppTheme.warningColor,
                ),
              );
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  void _showSearchSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search Settings'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Search settings...',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.search),
          ),
          onSubmitted: (value) {
            Navigator.pop(context);
            // TODO: Implement settings search
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}
