import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';
import 'package:watch/screens/interventions/interventions_screen.dart';

class InterventionDetailScreen extends StatefulWidget {
  final Intervention intervention;

  const InterventionDetailScreen({super.key, required this.intervention});

  @override
  State<InterventionDetailScreen> createState() =>
      _InterventionDetailScreenState();
}

class _InterventionDetailScreenState extends State<InterventionDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isInProgress = false;
  int _currentStep = 0;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              _buildAppBar(),

              // Hero Section
              _buildHeroSection(),

              // Tab Bar
              _buildTabBar(),

              // Tab Bar View
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildOverviewTab(),
                    _buildInstructionsTab(),
                    _buildBenefitsTab(),
                    _buildTipsTab(),
                  ],
                ),
              ),

              // Action Buttons
              _buildActionButtons(),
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
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios),
            color: AppTheme.textPrimary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.intervention.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            onPressed: () => _toggleFavorite(),
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? AppTheme.errorColor : AppTheme.textSecondary,
            ),
          ),
          IconButton(
            onPressed: () => _showShareDialog(),
            icon: const Icon(Icons.share),
            color: AppTheme.textSecondary,
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getCategoryColor(
              widget.intervention.category,
            ).withValues(alpha: 0.1),
            _getCategoryColor(
              widget.intervention.category,
            ).withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _getCategoryColor(
            widget.intervention.category,
          ).withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getCategoryColor(
                    widget.intervention.category,
                  ).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getCategoryIcon(widget.intervention.category),
                  color: _getCategoryColor(widget.intervention.category),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.intervention.category,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: _getCategoryColor(widget.intervention.category),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.intervention.title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            widget.intervention.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textSecondary,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              _buildInfoChip(
                widget.intervention.duration,
                Icons.access_time,
                AppTheme.primaryColor,
              ),
              const SizedBox(width: 8),
              _buildInfoChip(
                widget.intervention.difficulty,
                Icons.bar_chart,
                _getDifficultyColor(widget.intervention.difficulty),
              ),
              const SizedBox(width: 8),
              _buildInfoChip(
                '${widget.intervention.instructions.length} steps',
                Icons.list,
                AppTheme.accentColor,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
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
        labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        tabs: const [
          Tab(text: 'Overview'),
          Tab(text: 'Steps'),
          Tab(text: 'Benefits'),
          Tab(text: 'Tips'),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Quick Start Guide
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.play_circle_outline,
                        color: AppTheme.primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Quick Start',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'This intervention helps with ${widget.intervention.category.toLowerCase()} through evidence-based CBT techniques. It takes approximately ${widget.intervention.duration} to complete.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // When to Use
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.schedule,
                        color: AppTheme.accentColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'When to Use',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ..._getWhenToUse().map((item) => _buildBulletPoint(item)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Preparation
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.checklist,
                        color: AppTheme.successColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Preparation',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ..._getPreparationSteps().map(
                    (item) => _buildBulletPoint(item),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          if (_isInProgress) ...[
            // Progress Indicator
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Step ${_currentStep + 1} of ${widget.intervention.instructions.length}',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                        ),
                        Text(
                          '${((_currentStep + 1) / widget.intervention.instructions.length * 100).round()}%',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value:
                          (_currentStep + 1) /
                          widget.intervention.instructions.length,
                      backgroundColor: AppTheme.textLight.withValues(
                        alpha: 0.2,
                      ),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Instructions List
          ...widget.intervention.instructions.asMap().entries.map((entry) {
            final index = entry.key;
            final instruction = entry.value;
            final isActive = _isInProgress && index == _currentStep;
            final isCompleted = _isInProgress && index < _currentStep;

            return _buildInstructionStep(
              index + 1,
              instruction,
              isActive: isActive,
              isCompleted: isCompleted,
            );
          }),

          if (_isInProgress &&
              _currentStep < widget.intervention.instructions.length) ...[
            const SizedBox(height: 24),
            Row(
              children: [
                if (_currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _currentStep--;
                        });
                      },
                      child: const Text('Previous'),
                    ),
                  ),
                if (_currentStep > 0) const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentStep <
                          widget.intervention.instructions.length - 1) {
                        setState(() {
                          _currentStep++;
                        });
                      } else {
                        _completeIntervention();
                      }
                    },
                    child: Text(
                      _currentStep < widget.intervention.instructions.length - 1
                          ? 'Next Step'
                          : 'Complete',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInstructionStep(
    int stepNumber,
    String instruction, {
    bool isActive = false,
    bool isCompleted = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: isActive
          ? AppTheme.primaryColor.withValues(alpha: 0.1)
          : isCompleted
          ? AppTheme.successColor.withValues(alpha: 0.1)
          : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isCompleted
                    ? AppTheme.successColor
                    : isActive
                    ? AppTheme.primaryColor
                    : AppTheme.textLight.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text(
                        stepNumber.toString(),
                        style: TextStyle(
                          color: isActive
                              ? Colors.white
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                instruction,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isActive
                      ? AppTheme.textPrimary
                      : isCompleted
                      ? AppTheme.textSecondary
                      : AppTheme.textSecondary,
                  height: 1.5,
                  fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefitsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.favorite,
                        color: AppTheme.successColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Benefits',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...widget.intervention.benefits.map(
                    (benefit) => _buildBenefitItem(benefit),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Scientific Evidence
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.science,
                        color: AppTheme.accentColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Scientific Evidence',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'This intervention is based on Cognitive Behavioral Therapy (CBT) principles, which have been extensively researched and proven effective for managing ${widget.intervention.category.toLowerCase()}.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitItem(String benefit) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: AppTheme.successColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              benefit,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb,
                        color: AppTheme.warningColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Helpful Tips',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...widget.intervention.tips.map((tip) => _buildTipItem(tip)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Troubleshooting
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.help_outline,
                        color: AppTheme.primaryColor,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Troubleshooting',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildTipItem(
                    'If you feel overwhelmed, pause and take three deep breaths',
                  ),
                  _buildTipItem(
                    'It\'s okay if it doesn\'t work perfectly the first time',
                  ),
                  _buildTipItem('Practice regularly for better results'),
                  _buildTipItem(
                    'Consult a mental health professional if symptoms persist',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: AppTheme.warningColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              tip,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 4,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: AppTheme.textSecondary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          if (!_isInProgress)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _startIntervention,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Intervention'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
          else
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _stopIntervention,
                icon: const Icon(Icons.stop),
                label: const Text('Stop Intervention'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () => _addToFavorites(),
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    size: 18,
                  ),
                  label: Text(_isFavorite ? 'Favorited' : 'Add to Favorites'),
                ),
              ),
              Expanded(
                child: TextButton.icon(
                  onPressed: () => _showFeedbackDialog(),
                  icon: const Icon(Icons.feedback_outlined, size: 18),
                  label: const Text('Feedback'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _startIntervention() {
    setState(() {
      _isInProgress = true;
      _currentStep = 0;
    });
    _tabController.animateTo(1); // Switch to Instructions tab
  }

  void _stopIntervention() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Stop Intervention'),
        content: const Text(
          'Are you sure you want to stop this intervention? Your progress will be lost.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Continue'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isInProgress = false;
                _currentStep = 0;
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Stop'),
          ),
        ],
      ),
    );
  }

  void _completeIntervention() {
    setState(() {
      _isInProgress = false;
      _currentStep = 0;
    });

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 Intervention Complete!'),
        content: const Text(
          'Great job completing this intervention. How are you feeling now?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showMoodCheckIn();
            },
            child: const Text('Rate My Mood'),
          ),
        ],
      ),
    );
  }

  void _showMoodCheckIn() {
    // TODO: Show mood check-in dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Mood check-in feature coming soon!'),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite ? 'Added to favorites' : 'Removed from favorites',
        ),
        backgroundColor: AppTheme.successColor,
      ),
    );
  }

  void _addToFavorites() {
    _toggleFavorite();
  }

  void _showShareDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Share Intervention'),
        content: Text(
          'Share "${widget.intervention.title}" with others to help them with their mental wellness journey.',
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
                  content: Text('Intervention shared successfully!'),
                  backgroundColor: AppTheme.successColor,
                ),
              );
            },
            child: const Text('Share'),
          ),
        ],
      ),
    );
  }

  void _showFeedbackDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Feedback'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('How helpful was this intervention?'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (index) {
                return IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Thank you for rating ${index + 1} stars!',
                        ),
                        backgroundColor: AppTheme.successColor,
                      ),
                    );
                  },
                  icon: Icon(Icons.star, color: AppTheme.warningColor),
                );
              }),
            ),
          ],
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

  List<String> _getWhenToUse() {
    switch (widget.intervention.category) {
      case 'Anxiety':
        return [
          'When feeling anxious or overwhelmed',
          'Before stressful situations',
          'During panic attacks',
          'When thoughts are racing',
        ];
      case 'Depression':
        return [
          'When feeling low or unmotivated',
          'During periods of sadness',
          'When lacking energy',
          'To build positive momentum',
        ];
      case 'Stress':
        return [
          'When feeling stressed or tense',
          'After a difficult day',
          'Before important events',
          'When muscles feel tight',
        ];
      case 'Sleep':
        return [
          'Before bedtime',
          'When having trouble falling asleep',
          'After a restless night',
          'To establish better sleep habits',
        ];
      default:
        return ['When you need emotional support', 'During difficult moments'];
    }
  }

  List<String> _getPreparationSteps() {
    return [
      'Find a quiet, comfortable space',
      'Turn off distractions (phone, TV, etc.)',
      'Set aside ${widget.intervention.duration}',
      'Have a glass of water nearby',
      'Get into a comfortable position',
    ];
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Anxiety':
        return AppTheme.warningColor;
      case 'Depression':
        return AppTheme.secondaryColor;
      case 'Stress':
        return AppTheme.accentColor;
      case 'Sleep':
        return AppTheme.successColor;
      default:
        return AppTheme.primaryColor;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Anxiety':
        return Icons.psychology;
      case 'Depression':
        return Icons.favorite;
      case 'Stress':
        return Icons.spa;
      case 'Sleep':
        return Icons.bedtime;
      default:
        return Icons.self_improvement;
    }
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return AppTheme.successColor;
      case 'Medium':
        return AppTheme.warningColor;
      case 'Hard':
        return AppTheme.errorColor;
      default:
        return AppTheme.textSecondary;
    }
  }
}
