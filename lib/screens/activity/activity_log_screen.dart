import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';
import 'package:watch/widgets/navigation_drawer.dart';

class ActivityLogScreen extends StatefulWidget {
  const ActivityLogScreen({super.key});

  @override
  State<ActivityLogScreen> createState() => _ActivityLogScreenState();
}

class _ActivityLogScreenState extends State<ActivityLogScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late TabController _tabController;
  
  final List<ActivityEntry> _activities = [];
  final List<String> _activityTypes = ['All', 'Exercise', 'Social', 'Work', 'Leisure', 'Health', 'Other'];
  int _selectedTypeIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _generateMockActivities();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _generateMockActivities() {
    final now = DateTime.now();
    _activities.addAll([
      ActivityEntry(
        id: '1',
        title: 'Morning Run',
        description: 'Started my day with a refreshing 5km run in the park',
        type: 'Exercise',
        timestamp: now.subtract(const Duration(hours: 2)),
        duration: const Duration(minutes: 35),
        mood: 4,
        location: 'Central Park',
        tags: ['running', 'outdoor', 'cardio'],
        images: ['mock_image_1.jpg'],
      ),
      ActivityEntry(
        id: '2',
        title: 'Team Meeting',
        description: 'Productive discussion about the new project roadmap',
        type: 'Work',
        timestamp: now.subtract(const Duration(hours: 4)),
        duration: const Duration(hours: 1, minutes: 30),
        mood: 3,
        location: 'Office',
        tags: ['meeting', 'project', 'team'],
        images: [],
      ),
      ActivityEntry(
        id: '3',
        title: 'Lunch with Sarah',
        description: 'Caught up with an old friend over delicious pasta',
        type: 'Social',
        timestamp: now.subtract(const Duration(hours: 6)),
        duration: const Duration(hours: 1, minutes: 15),
        mood: 5,
        location: 'Italian Bistro',
        tags: ['friends', 'food', 'social'],
        images: ['mock_image_2.jpg', 'mock_image_3.jpg'],
      ),
      ActivityEntry(
        id: '4',
        title: 'Reading Session',
        description: 'Finished chapter 5 of "Atomic Habits" - very insightful',
        type: 'Leisure',
        timestamp: now.subtract(const Duration(days: 1, hours: 2)),
        duration: const Duration(minutes: 45),
        mood: 4,
        location: 'Home',
        tags: ['reading', 'self-improvement', 'books'],
        images: [],
      ),
      ActivityEntry(
        id: '5',
        title: 'Yoga Class',
        description: 'Attended a beginner-friendly hatha yoga session',
        type: 'Health',
        timestamp: now.subtract(const Duration(days: 1, hours: 8)),
        duration: const Duration(hours: 1),
        mood: 4,
        location: 'Wellness Center',
        tags: ['yoga', 'mindfulness', 'flexibility'],
        images: ['mock_image_4.jpg'],
      ),
      ActivityEntry(
        id: '6',
        title: 'Grocery Shopping',
        description: 'Weekly grocery run - focused on healthy meal prep ingredients',
        type: 'Other',
        timestamp: now.subtract(const Duration(days: 2, hours: 3)),
        duration: const Duration(minutes: 40),
        mood: 3,
        location: 'Whole Foods',
        tags: ['shopping', 'healthy-eating', 'meal-prep'],
        images: [],
      ),
    ]);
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
          child: Column(
            children: [
              // Custom App Bar
              _buildAppBar(),
              
              // Tab Bar
              _buildTabBar(),
              
              // Tab Bar View
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildActivityLogTab(),
                    _buildAddActivityTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _tabController.animateTo(1),
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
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
            'Activity Log',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => _showFilterDialog(),
            icon: const Icon(Icons.filter_list),
            color: AppTheme.textPrimary,
          ),
          IconButton(
            onPressed: () => _showStatsDialog(),
            icon: const Icon(Icons.analytics),
            color: AppTheme.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppTheme.primaryColor,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: AppTheme.textSecondary,
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
        tabs: const [
          Tab(
            icon: Icon(Icons.list, size: 20),
            text: 'Activity Log',
          ),
          Tab(
            icon: Icon(Icons.add_circle, size: 20),
            text: 'Add Activity',
          ),
        ],
      ),
    );
  }

  Widget _buildActivityLogTab() {
    return Column(
      children: [
        const SizedBox(height: 16),
        
        // Activity Type Filter
        _buildActivityTypeFilter(),
        
        // Activity List
        Expanded(
          child: _buildActivityList(),
        ),
      ],
    );
  }

  Widget _buildActivityTypeFilter() {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _activityTypes.length,
        itemBuilder: (context, index) {
          final type = _activityTypes[index];
          final isSelected = _selectedTypeIndex == index;
          
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(type),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedTypeIndex = index;
                });
              },
              selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
              checkmarkColor: AppTheme.primaryColor,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActivityList() {
    final filteredActivities = _selectedTypeIndex == 0 
        ? _activities 
        : _activities.where((activity) => activity.type == _activityTypes[_selectedTypeIndex]).toList();

    if (filteredActivities.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredActivities.length,
      itemBuilder: (context, index) {
        final activity = filteredActivities[index];
        return _buildActivityCard(activity);
      },
    );
  }

  Widget _buildActivityCard(ActivityEntry activity) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _showActivityDetail(activity),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getActivityTypeColor(activity.type).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getActivityTypeIcon(activity.type),
                      color: _getActivityTypeColor(activity.type),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatTimestamp(activity.timestamp),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Mood Indicator
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getMoodColor(activity.mood).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getMoodIcon(activity.mood),
                          size: 14,
                          color: _getMoodColor(activity.mood),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          activity.mood.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _getMoodColor(activity.mood),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Description
              Text(
                activity.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 12),
              
              // Tags
              if (activity.tags.isNotEmpty)
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: activity.tags.take(3).map((tag) => _buildTag(tag)).toList(),
                ),
              
              const SizedBox(height: 12),
              
              // Footer Info
              Row(
                children: [
                  Icon(Icons.access_time, size: 14, color: AppTheme.textLight),
                  const SizedBox(width: 4),
                  Text(
                    _formatDuration(activity.duration),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textLight,
                    ),
                  ),
                  const SizedBox(width: 16),
                  if (activity.location.isNotEmpty) ...[
                    Icon(Icons.location_on, size: 14, color: AppTheme.textLight),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        activity.location,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textLight,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (activity.images.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.photo_library,
                            size: 12,
                            color: AppTheme.primaryColor,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '${activity.images.length}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String tag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.accentColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.accentColor.withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        '#$tag',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: AppTheme.accentColor,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_note,
            size: 64,
            color: AppTheme.textLight,
          ),
          const SizedBox(height: 16),
          Text(
            'No activities found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start logging your daily activities',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textLight,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _tabController.animateTo(1),
            icon: const Icon(Icons.add),
            label: const Text('Add Activity'),
          ),
        ],
      ),
    );
  }

  Widget _buildAddActivityTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          
          // Quick Add Buttons
          _buildQuickAddSection(),
          
          const SizedBox(height: 24),
          
          // Camera/Gallery Section
          _buildCameraGallerySection(),
          
          const SizedBox(height: 24),
          
          // Manual Entry Form
          _buildManualEntryForm(),
        ],
      ),
    );
  }

  Widget _buildQuickAddSection() {
    final quickActivities = [
      {'title': 'Exercise', 'icon': Icons.fitness_center, 'color': AppTheme.primaryColor},
      {'title': 'Meal', 'icon': Icons.restaurant, 'color': AppTheme.secondaryColor},
      {'title': 'Work', 'icon': Icons.work, 'color': AppTheme.accentColor},
      {'title': 'Social', 'icon': Icons.people, 'color': AppTheme.warningColor},
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Add',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.5,
              ),
              itemCount: quickActivities.length,
              itemBuilder: (context, index) {
                final activity = quickActivities[index];
                return _buildQuickAddButton(
                  activity['title'] as String,
                  activity['icon'] as IconData,
                  activity['color'] as Color,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAddButton(String title, IconData icon, Color color) {
    return InkWell(
      onTap: () => _showQuickAddDialog(title),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraGallerySection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Add with Photos',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildCameraGalleryButton(
                    'Take Photo',
                    Icons.camera_alt,
                    AppTheme.primaryColor,
                    () => _showCameraDialog(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildCameraGalleryButton(
                    'Choose from Gallery',
                    Icons.photo_library,
                    AppTheme.secondaryColor,
                    () => _showGalleryDialog(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraGalleryButton(String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: color,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManualEntryForm() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manual Entry',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            
            // Title Field
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Activity Title',
                hintText: 'e.g., Morning Run',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Description Field
            TextFormField(
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Tell us about your activity...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Activity Type Dropdown
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Activity Type',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.category),
              ),
              items: _activityTypes.skip(1).map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {},
            ),
            
            const SizedBox(height: 16),
            
            // Duration and Mood Row
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Duration (min)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.timer),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    decoration: const InputDecoration(
                      labelText: 'Mood (1-5)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.mood),
                    ),
                    items: List.generate(5, (index) => index + 1).map((mood) {
                      return DropdownMenuItem(
                        value: mood,
                        child: Row(
                          children: [
                            Icon(_getMoodIcon(mood), size: 16),
                            const SizedBox(width: 8),
                            Text(mood.toString()),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {},
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Location Field
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Location (optional)',
                hintText: 'Where did this happen?',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Tags Field
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Tags (optional)',
                hintText: 'e.g., running, outdoor, cardio',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.tag),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _saveActivity,
                icon: const Icon(Icons.save),
                label: const Text('Save Activity'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showActivityDetail(ActivityEntry activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(activity.title),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Type: ${activity.type}'),
              const SizedBox(height: 8),
              Text('Time: ${_formatTimestamp(activity.timestamp)}'),
              const SizedBox(height: 8),
              Text('Duration: ${_formatDuration(activity.duration)}'),
              const SizedBox(height: 8),
              Text('Mood: ${activity.mood}/5'),
              if (activity.location.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('Location: ${activity.location}'),
              ],
              const SizedBox(height: 12),
              Text(
                activity.description,
                style: const TextStyle(fontSize: 14),
              ),
              if (activity.tags.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 4,
                  children: activity.tags.map((tag) => _buildTag(tag)).toList(),
                ),
              ],
              if (activity.images.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text('Photos: ${activity.images.length} attached'),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Edit activity
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }

  void _showQuickAddDialog(String activityType) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add $activityType Activity'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Activity Title',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Duration (minutes)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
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
                SnackBar(
                  content: Text('$activityType activity added!'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showCameraDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Take Photo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 200,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey),
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 48,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            const Text('Camera functionality will be implemented with proper permissions and image handling.'),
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
                  content: Text('Photo captured! (Mock implementation)'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Capture'),
          ),
        ],
      ),
    );
  }

  void _showGalleryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose from Gallery'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: const Icon(
                    Icons.image,
                    color: Colors.grey,
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            const Text('Gallery integration will be implemented with proper image picker functionality.'),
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
                  content: Text('Photos selected! (Mock implementation)'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Select'),
          ),
        ],
      ),
    );
  }

  void _saveActivity() {
    // TODO: Implement actual save functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Activity saved successfully!'),
        backgroundColor: AppTheme.successColor,
      ),
    );
    _tabController.animateTo(0); // Switch back to activity log tab
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Activities'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Filter options:'),
            const SizedBox(height: 16),
            CheckboxListTile(
              title: const Text('This week'),
              value: false,
              onChanged: (value) {},
            ),
            CheckboxListTile(
              title: const Text('High mood only'),
              value: false,
              onChanged: (value) {},
            ),
            CheckboxListTile(
              title: const Text('With photos'),
              value: false,
              onChanged: (value) {},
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

  void _showStatsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Activity Statistics'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Activities: ${_activities.length}'),
            const SizedBox(height: 8),
            Text('This Week: ${_activities.where((a) => DateTime.now().difference(a.timestamp).inDays <= 7).length}'),
            const SizedBox(height: 8),
            Text('Average Mood: ${(_activities.map((a) => a.mood).reduce((a, b) => a + b) / _activities.length).toStringAsFixed(1)}'),
            const SizedBox(height: 8),
            const Text('Most Common Type: Exercise'),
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

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inDays == 0) {
      return 'Today ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays == 1) {
      return 'Yesterday ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays < 7) {
      final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return '${weekdays[timestamp.weekday - 1]} ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else {
      return '${timestamp.day}/${timestamp.month} ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
  }

  String _formatDuration(Duration duration) {
    if (duration.inHours > 0) {
      return '${duration.inHours}h ${duration.inMinutes % 60}m';
    } else {
      return '${duration.inMinutes}m';
    }
  }

  Color _getActivityTypeColor(String type) {
    switch (type) {
      case 'Exercise': return AppTheme.primaryColor;
      case 'Social': return AppTheme.warningColor;
      case 'Work': return AppTheme.accentColor;
      case 'Leisure': return AppTheme.secondaryColor;
      case 'Health': return AppTheme.successColor;
      default: return AppTheme.textSecondary;
    }
  }

  IconData _getActivityTypeIcon(String type) {
    switch (type) {
      case 'Exercise': return Icons.fitness_center;
      case 'Social': return Icons.people;
      case 'Work': return Icons.work;
      case 'Leisure': return Icons.book;
      case 'Health': return Icons.health_and_safety;
      default: return Icons.event_note;
    }
  }

  Color _getMoodColor(int mood) {
    switch (mood) {
      case 5: return AppTheme.successColor;
      case 4: return AppTheme.primaryColor;
      case 3: return AppTheme.accentColor;
      case 2: return AppTheme.warningColor;
      case 1: return AppTheme.errorColor;
      default: return AppTheme.textSecondary;
    }
  }

  IconData _getMoodIcon(int mood) {
    switch (mood) {
      case 5: return Icons.sentiment_very_satisfied;
      case 4: return Icons.sentiment_satisfied;
      case 3: return Icons.sentiment_neutral;
      case 2: return Icons.sentiment_dissatisfied;
      case 1: return Icons.sentiment_very_dissatisfied;
      default: return Icons.help_outline;
    }
  }
}

class ActivityEntry {
  final String id;
  final String title;
  final String description;
  final String type;
  final DateTime timestamp;
  final Duration duration;
  final int mood; // 1-5 scale
  final String location;
  final List<String> tags;
  final List<String> images; // Mock image paths

  ActivityEntry({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.timestamp,
    required this.duration,
    required this.mood,
    required this.location,
    required this.tags,
    required this.images,
  });
}
