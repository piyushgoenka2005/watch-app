import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';
import 'package:watch/widgets/navigation_drawer.dart';
import 'package:watch/screens/interventions/intervention_detail_screen.dart';

class InterventionsScreen extends StatefulWidget {
  const InterventionsScreen({super.key});

  @override
  State<InterventionsScreen> createState() => _InterventionsScreenState();
}

class _InterventionsScreenState extends State<InterventionsScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final List<InterventionCategory> _categories = [];
  int _selectedCategoryIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadInterventions();
  }

  void _loadInterventions() {
    _categories.addAll([
      InterventionCategory(
        name: 'All',
        icon: Icons.grid_view,
        color: AppTheme.primaryColor,
        interventions: [],
      ),
      InterventionCategory(
        name: 'Anxiety',
        icon: Icons.psychology,
        color: AppTheme.warningColor,
        interventions: [
          Intervention(
            id: 'anxiety_1',
            title: '5-4-3-2-1 Grounding',
            description: 'Use your senses to ground yourself in the present moment',
            category: 'Anxiety',
            duration: '3-5 minutes',
            difficulty: 'Easy',
            instructions: [
              'Find 5 things you can see around you',
              'Identify 4 things you can touch',
              'Listen for 3 sounds in your environment',
              'Notice 2 scents or smells',
              'Think of 1 thing you can taste',
            ],
            benefits: [
              'Reduces anxiety and panic',
              'Grounds you in the present',
              'Can be done anywhere',
            ],
            tips: [
              'Take your time with each step',
              'Focus on details of what you observe',
              'Use this when feeling overwhelmed',
            ],
          ),
          Intervention(
            id: 'anxiety_2',
            title: 'Box Breathing',
            description: 'Calm your nervous system with structured breathing',
            category: 'Anxiety',
            duration: '5-10 minutes',
            difficulty: 'Easy',
            instructions: [
              'Inhale slowly for 4 counts',
              'Hold your breath for 4 counts',
              'Exhale slowly for 4 counts',
              'Hold empty for 4 counts',
              'Repeat this cycle 4-8 times',
            ],
            benefits: [
              'Activates parasympathetic nervous system',
              'Reduces stress hormones',
              'Improves focus and clarity',
            ],
            tips: [
              'Start with shorter counts if needed',
              'Focus on smooth, even breathing',
              'Practice regularly for best results',
            ],
          ),
        ],
      ),
      InterventionCategory(
        name: 'Depression',
        icon: Icons.favorite,
        color: AppTheme.secondaryColor,
        interventions: [
          Intervention(
            id: 'depression_1',
            title: 'Behavioral Activation',
            description: 'Schedule pleasant activities to boost mood',
            category: 'Depression',
            duration: '15-30 minutes',
            difficulty: 'Medium',
            instructions: [
              'List 3 activities you used to enjoy',
              'Choose one small, achievable activity',
              'Schedule it for today or tomorrow',
              'Commit to doing it regardless of mood',
              'Notice any mood changes afterward',
            ],
            benefits: [
              'Breaks cycle of inactivity',
              'Increases positive experiences',
              'Builds momentum for recovery',
            ],
            tips: [
              'Start with very small activities',
              'Focus on action, not feeling',
              'Celebrate small victories',
            ],
          ),
          Intervention(
            id: 'depression_2',
            title: 'Gratitude Practice',
            description: 'Shift focus to positive aspects of life',
            category: 'Depression',
            duration: '5-10 minutes',
            difficulty: 'Easy',
            instructions: [
              'Write down 3 things you\'re grateful for',
              'Include why you\'re grateful for each',
              'Focus on specific details',
              'Include at least one small thing',
              'Read your list aloud or silently',
            ],
            benefits: [
              'Improves mood and outlook',
              'Increases life satisfaction',
              'Strengthens resilience',
            ],
            tips: [
              'Be specific rather than general',
              'Include people, experiences, and things',
              'Practice daily for best results',
            ],
          ),
        ],
      ),
      InterventionCategory(
        name: 'Stress',
        icon: Icons.spa,
        color: AppTheme.accentColor,
        interventions: [
          Intervention(
            id: 'stress_1',
            title: 'Progressive Muscle Relaxation',
            description: 'Release physical tension through systematic relaxation',
            category: 'Stress',
            duration: '10-20 minutes',
            difficulty: 'Medium',
            instructions: [
              'Find a comfortable position',
              'Start with your toes - tense for 5 seconds, then relax',
              'Move up to calves, thighs, abdomen',
              'Continue with arms, shoulders, neck, face',
              'Notice the contrast between tension and relaxation',
            ],
            benefits: [
              'Reduces muscle tension',
              'Lowers stress hormones',
              'Improves sleep quality',
            ],
            tips: [
              'Don\'t hold tension too tightly',
              'Focus on the relaxation phase',
              'Practice in a quiet environment',
            ],
          ),
        ],
      ),
      InterventionCategory(
        name: 'Sleep',
        icon: Icons.bedtime,
        color: AppTheme.successColor,
        interventions: [
          Intervention(
            id: 'sleep_1',
            title: 'Sleep Hygiene Check',
            description: 'Optimize your environment and habits for better sleep',
            category: 'Sleep',
            duration: '10 minutes',
            difficulty: 'Easy',
            instructions: [
              'Review your bedroom temperature (60-67°F)',
              'Check for light sources and minimize them',
              'Assess noise levels and use earplugs if needed',
              'Evaluate your mattress and pillow comfort',
              'Set a consistent bedtime routine',
            ],
            benefits: [
              'Improves sleep quality',
              'Reduces time to fall asleep',
              'Enhances daytime alertness',
            ],
            tips: [
              'Make changes gradually',
              'Be consistent with timing',
              'Avoid screens 1 hour before bed',
            ],
          ),
        ],
      ),
    ]);

    // Populate "All" category with all interventions
    final allInterventions = <Intervention>[];
    for (final category in _categories.skip(1)) {
      allInterventions.addAll(category.interventions);
    }
    _categories[0] = _categories[0].copyWith(interventions: allInterventions);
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
              
              // Category Tabs
              _buildCategoryTabs(),
              
              // Interventions List
              Expanded(
                child: _buildInterventionsList(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFavoriteInterventions(),
        backgroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.favorite, color: Colors.white),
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
            'Interventions',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => _showSearchDialog(),
            icon: const Icon(Icons.search),
            color: AppTheme.textPrimary,
          ),
          IconButton(
            onPressed: () => _showInfoDialog(),
            icon: const Icon(Icons.info_outline),
            color: AppTheme.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategoryIndex == index;
          
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: FilterChip(
              avatar: Icon(
                category.icon,
                size: 18,
                color: isSelected ? Colors.white : category.color,
              ),
              label: Text(category.name),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategoryIndex = index;
                });
              },
              selectedColor: category.color,
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInterventionsList() {
    final selectedCategory = _categories[_selectedCategoryIndex];
    final interventions = selectedCategory.interventions;

    if (interventions.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: interventions.length,
      itemBuilder: (context, index) {
        final intervention = interventions[index];
        return _buildInterventionCard(intervention);
      },
    );
  }

  Widget _buildInterventionCard(Intervention intervention) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _navigateToDetail(intervention),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(intervention.category).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getCategoryIcon(intervention.category),
                      color: _getCategoryColor(intervention.category),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          intervention.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          intervention.description,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _toggleFavorite(intervention),
                    icon: Icon(
                      Icons.favorite_border,
                      color: AppTheme.textLight,
                      size: 20,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              Row(
                children: [
                  _buildInfoChip(intervention.duration, Icons.access_time, AppTheme.primaryColor),
                  const SizedBox(width: 8),
                  _buildInfoChip(intervention.difficulty, Icons.bar_chart, _getDifficultyColor(intervention.difficulty)),
                  const SizedBox(width: 8),
                  _buildInfoChip(intervention.category, Icons.category, _getCategoryColor(intervention.category)),
                ],
              ),
              
              const SizedBox(height: 12),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${intervention.instructions.length} steps',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'Start',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        color: AppTheme.primaryColor,
                        size: 16,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.self_improvement,
            size: 64,
            color: AppTheme.textLight,
          ),
          const SizedBox(height: 16),
          Text(
            'No interventions available',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Check back later for new CBT exercises',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _navigateToDetail(Intervention intervention) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => InterventionDetailScreen(intervention: intervention),
      ),
    );
  }

  void _toggleFavorite(Intervention intervention) {
    // TODO: Implement favorite functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added "${intervention.title}" to favorites'),
        backgroundColor: AppTheme.successColor,
      ),
    );
  }

  void _showFavoriteInterventions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Favorite Interventions'),
        content: const Text('Your favorite interventions will appear here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search Interventions'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Search by name, category, or keyword...',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            Navigator.pop(context);
            // TODO: Implement search functionality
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

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Interventions'),
        content: const Text(
          'These CBT-based micro-interventions are designed to help you manage anxiety, depression, stress, and improve overall mental wellness. Each intervention includes step-by-step instructions and helpful tips.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Anxiety': return AppTheme.warningColor;
      case 'Depression': return AppTheme.secondaryColor;
      case 'Stress': return AppTheme.accentColor;
      case 'Sleep': return AppTheme.successColor;
      default: return AppTheme.primaryColor;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Anxiety': return Icons.psychology;
      case 'Depression': return Icons.favorite;
      case 'Stress': return Icons.spa;
      case 'Sleep': return Icons.bedtime;
      default: return Icons.self_improvement;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy': return AppTheme.successColor;
      case 'Medium': return AppTheme.warningColor;
      case 'Hard': return AppTheme.errorColor;
      default: return AppTheme.textSecondary;
    }
  }
}

class InterventionCategory {
  final String name;
  final IconData icon;
  final Color color;
  final List<Intervention> interventions;

  InterventionCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.interventions,
  });

  InterventionCategory copyWith({
    String? name,
    IconData? icon,
    Color? color,
    List<Intervention>? interventions,
  }) {
    return InterventionCategory(
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      interventions: interventions ?? this.interventions,
    );
  }
}

class Intervention {
  final String id;
  final String title;
  final String description;
  final String category;
  final String duration;
  final String difficulty;
  final List<String> instructions;
  final List<String> benefits;
  final List<String> tips;

  Intervention({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.duration,
    required this.difficulty,
    required this.instructions,
    required this.benefits,
    required this.tips,
  });
}
