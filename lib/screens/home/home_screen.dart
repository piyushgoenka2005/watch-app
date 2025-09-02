import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:watch/core/constants/app_constants.dart';
import 'package:watch/core/theme/app_theme.dart';
import 'package:watch/widgets/navigation_drawer.dart';
import 'package:watch/widgets/notification_popup.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _handleQuickActionTap(String actionTitle) {
    switch (actionTitle) {
      case 'Journal':
        context.go(AppConstants.journalRoute);
        break;
      case 'Breathing':
        // TODO: Navigate to breathing exercises
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Breathing exercises coming soon!'),
            backgroundColor: AppTheme.secondaryColor,
          ),
        );
        break;
      case 'Meditation':
        // TODO: Navigate to meditation
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Meditation features coming soon!'),
            backgroundColor: AppTheme.accentColor,
          ),
        );
        break;
      case 'Progress':
        // TODO: Navigate to progress tracking
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Progress tracking coming soon!'),
            backgroundColor: AppTheme.successColor,
          ),
        );
        break;
    }
  }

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
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 80,
                floating: false,
                pinned: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                  icon: const Icon(Icons.menu),
                  color: AppTheme.textPrimary,
                ),
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    AppConstants.appName,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: AppTheme.backgroundGradient,
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    onPressed: () => _showNotificationDemo(),
                    icon: const Icon(Icons.notifications_outlined),
                    color: AppTheme.textPrimary,
                  ),
                  IconButton(
                    onPressed: () => context.go(AppConstants.profileRoute),
                    icon: const Icon(Icons.person_outline),
                    color: AppTheme.textPrimary,
                  ),
                ],
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Welcome Section
                      _buildWelcomeSection(),
                      const SizedBox(height: 32),

                      // Quick Mood Input
                      _buildMoodInputSection(),
                      const SizedBox(height: 32),

                      // Overview Cards
                      _buildOverviewSection(),
                      const SizedBox(height: 32),

                      // Quick Actions
                      _buildQuickActionsSection(),
                      const SizedBox(height: 32),

                      // Today's Insight
                      _buildInsightSection(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back!',
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'How are you feeling today? Let\'s check in on your mental wellness.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildMoodInputSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Mood Check',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Tap to select your current mood:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            
            // Mood Options
            Row(
              children: List.generate(
                5,
                (index) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: index == 0 ? 0 : 4,
                      right: index == 4 ? 0 : 4,
                    ),
                    child: _buildMoodOption(index),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Submit Mood'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodOption(int index) {
    final moods = [
      {'emoji': '😊', 'label': 'Great', 'color': AppTheme.successColor},
      {'emoji': '😌', 'label': 'Good', 'color': AppTheme.secondaryColor},
      {'emoji': '😐', 'label': 'Okay', 'color': AppTheme.accentColor},
      {'emoji': '😔', 'label': 'Down', 'color': AppTheme.warningColor},
      {'emoji': '😢', 'label': 'Struggling', 'color': AppTheme.errorColor},
    ];
    
    final mood = moods[index];
    
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: AppTheme.textLight),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              mood['emoji'] as String,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              mood['label'] as String,
              style: TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondary,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'This Week',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
          children: [
            _buildOverviewCard('Weekly Mood', '7.2', '/10', '+0.8', true, Icons.mood, AppTheme.primaryColor),
            _buildOverviewCard('Journal Entries', '12', '', '+3', true, Icons.book, AppTheme.secondaryColor),
            _buildOverviewCard('Meditation', '45', 'min', '+15', true, Icons.self_improvement, AppTheme.accentColor),
            _buildOverviewCard('Sleep Quality', '6.8', '/10', '-0.3', false, Icons.bedtime, AppTheme.warningColor),
          ],
        ),
      ],
    );
  }

  Widget _buildOverviewCard(String title, String value, String unit, String change, bool isPositive, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: isPositive 
                        ? AppTheme.successColor.withValues(alpha: 0.1)
                        : AppTheme.errorColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    change,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: isPositive 
                          ? AppTheme.successColor
                          : AppTheme.errorColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Flexible(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      value,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (unit.isNotEmpty) ...[
                    const SizedBox(width: 2),
                    Text(
                      unit,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            final actions = [
              {'title': 'Journal', 'subtitle': 'Write your thoughts', 'icon': Icons.book_outlined, 'color': AppTheme.primaryColor},
              {'title': 'Breathing', 'subtitle': 'Calm your mind', 'icon': Icons.air, 'color': AppTheme.secondaryColor},
              {'title': 'Meditation', 'subtitle': 'Find peace', 'icon': Icons.self_improvement, 'color': AppTheme.accentColor},
              {'title': 'Progress', 'subtitle': 'Track growth', 'icon': Icons.trending_up, 'color': AppTheme.successColor},
            ];
            final action = actions[index];
            return _buildQuickActionCard(
              action['title'] as String,
              action['subtitle'] as String,
              action['icon'] as IconData,
              action['color'] as Color,
            );
          },
        ),
      ],
    );
  }

  Widget _buildQuickActionCard(String title, String subtitle, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _handleQuickActionTap(title),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Icon section
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 18,
                ),
              ),
              
              // Text section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondary,
                        fontSize: 10,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInsightSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.lightbulb_outline,
                    color: AppTheme.primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Today\'s Insight',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Based on your recent patterns, try taking a 5-minute breathing break. Your stress levels tend to peak around this time.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Breathing Exercise'),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppTheme.primaryColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showNotificationDemo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notification Demo'),
        content: const Text('Choose a notification type to preview:'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              NotificationService.showCBTPrompt(
                context,
                title: 'Take a Deep Breath',
                message: 'Notice your breathing. Take three slow, deep breaths and focus on the present moment.',
                onAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Great! You completed a mindful moment.'),
                      backgroundColor: AppTheme.successColor,
                    ),
                  );
                },
              );
            },
            child: const Text('CBT Prompt'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              NotificationService.showMoodCheckIn(
                context,
                onAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Mood logged successfully!'),
                      backgroundColor: AppTheme.accentColor,
                    ),
                  );
                },
              );
            },
            child: const Text('Mood Check'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              NotificationService.showJournalReminder(
                context,
                onAction: () {
                  context.go(AppConstants.journalRoute);
                },
              );
            },
            child: const Text('Journal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              NotificationService.showAchievement(
                context,
                title: 'Streak Champion!',
                message: 'You\'ve maintained your wellness routine for 7 days straight!',
                onAction: () {
                  context.go(AppConstants.moodProgressRoute);
                },
              );
            },
            child: const Text('Achievement'),
          ),
        ],
      ),
    );
  }
}
