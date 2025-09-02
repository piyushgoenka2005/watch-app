import 'package:flutter/material.dart';
import 'package:watch/core/theme/app_theme.dart';
import 'package:watch/widgets/navigation_drawer.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Text Journal Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final List<String> _selectedTags = [];
  final List<String> _availableTags = [
    'Happy', 'Sad', 'Anxious', 'Grateful', 'Stressed', 'Excited',
    'Calm', 'Frustrated', 'Hopeful', 'Tired', 'Motivated', 'Peaceful'
  ];

  // Voice Journal State
  bool _isRecording = false;
  bool _isProcessing = false;
  String _mockTranscription = '';
  double _recordingDuration = 0.0;

  // Journal History
  final List<JournalEntry> _journalHistory = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadMockHistory();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _loadMockHistory() {
    // Mock journal entries for demonstration
    _journalHistory.addAll([
      JournalEntry(
        id: '1',
        title: 'A Great Day',
        content: 'Today was amazing! I felt so productive and happy. The weather was perfect and I spent time with friends.',
        tags: ['Happy', 'Grateful'],
        type: JournalType.text,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      JournalEntry(
        id: '2',
        title: 'Morning Reflection',
        content: 'I woke up feeling a bit anxious about the presentation today, but I\'m trying to stay positive.',
        tags: ['Anxious', 'Hopeful'],
        type: JournalType.text,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      JournalEntry(
        id: '3',
        title: 'Voice Note - Evening Thoughts',
        content: 'Just finished a great workout session. Feeling energized and ready for tomorrow\'s challenges.',
        tags: ['Motivated', 'Excited'],
        type: JournalType.voice,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        duration: 45,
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
                    _buildTextJournalTab(),
                    _buildVoiceJournalTab(),
                    _buildHistoryTab(),
                  ],
                ),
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
            'Journal',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            color: AppTheme.textPrimary,
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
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
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.normal,
          fontSize: 14,
        ),
        tabs: const [
          Tab(
            icon: Icon(Icons.edit_outlined, size: 20),
            text: 'Text',
          ),
          Tab(
            icon: Icon(Icons.mic_outlined, size: 20),
            text: 'Voice',
          ),
          Tab(
            icon: Icon(Icons.history_outlined, size: 20),
            text: 'History',
          ),
        ],
      ),
    );
  }

  Widget _buildTextJournalTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          
          // Title Input
          _buildSectionTitle('Title'),
          const SizedBox(height: 8),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: 'Give your entry a title...',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Content Input
          _buildSectionTitle('Your Thoughts'),
          const SizedBox(height: 8),
          TextField(
            controller: _contentController,
            maxLines: 10,
            decoration: InputDecoration(
              hintText: 'Write about your day, feelings, thoughts, or anything on your mind...',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Tags Section
          _buildSectionTitle('Tags'),
          const SizedBox(height: 8),
          Text(
            'Select tags that describe your mood or the theme of your entry:',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          _buildTagsSection(),
          
          const SizedBox(height: 32),
          
          // Save Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _saveTextJournal,
              icon: const Icon(Icons.save),
              label: const Text('Save Entry'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceJournalTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 32),
          
          // Voice Recording Interface
          _buildVoiceRecordingInterface(),
          
          const SizedBox(height: 32),
          
          // Transcription Section
          if (_mockTranscription.isNotEmpty) _buildTranscriptionSection(),
          
          const SizedBox(height: 24),
          
          // Voice Recording Tips
          _buildVoiceRecordingTips(),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return Column(
      children: [
        // History Header
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                'Recent Entries',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list, size: 18),
                label: const Text('Filter'),
              ),
            ],
          ),
        ),
        
        // History List
        Expanded(
          child: _journalHistory.isEmpty
              ? _buildEmptyHistoryState()
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _journalHistory.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final entry = _journalHistory[index];
                    return _buildHistoryItem(entry);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppTheme.textPrimary,
      ),
    );
  }

  Widget _buildTagsSection() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _availableTags.map((tag) {
        final isSelected = _selectedTags.contains(tag);
        return FilterChip(
          label: Text(tag),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              if (selected) {
                _selectedTags.add(tag);
              } else {
                _selectedTags.remove(tag);
              }
            });
          },
          selectedColor: AppTheme.primaryColor.withValues(alpha: 0.2),
          checkmarkColor: AppTheme.primaryColor,
          labelStyle: TextStyle(
            color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildVoiceRecordingInterface() {
    return Column(
      children: [
        // Recording Animation
        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: _isRecording
                ? RadialGradient(
                    colors: [
                      AppTheme.primaryColor.withValues(alpha: 0.3),
                      AppTheme.primaryColor.withValues(alpha: 0.1),
                      Colors.transparent,
                    ],
                  )
                : null,
            border: Border.all(
              color: AppTheme.primaryColor.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Center(
            child: GestureDetector(
              onTap: _toggleRecording,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _isRecording ? 120 : 100,
                height: _isRecording ? 120 : 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isRecording ? AppTheme.errorColor : AppTheme.primaryColor,
                  boxShadow: [
                    BoxShadow(
                      color: (_isRecording ? AppTheme.errorColor : AppTheme.primaryColor)
                          .withValues(alpha: 0.3),
                      blurRadius: _isRecording ? 20 : 10,
                      spreadRadius: _isRecording ? 5 : 0,
                    ),
                  ],
                ),
                child: Icon(
                  _isRecording ? Icons.stop : Icons.mic,
                  size: _isRecording ? 50 : 40,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Recording Status
        Text(
          _isRecording
              ? 'Recording... ${_recordingDuration.toStringAsFixed(1)}s'
              : _isProcessing
                  ? 'Processing...'
                  : 'Tap to start recording',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: _isRecording ? AppTheme.errorColor : AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        
        const SizedBox(height: 12),
        
        if (!_isRecording && !_isProcessing)
          Text(
            'Speak naturally about your thoughts and feelings',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
      ],
    );
  }

  Widget _buildTranscriptionSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.transcribe,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Transcription',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    // Edit transcription
                  },
                  child: const Text('Edit'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              _mockTranscription,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _mockTranscription = '';
                      });
                    },
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Discard'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveVoiceJournal,
                    icon: const Icon(Icons.save),
                    label: const Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoiceRecordingTips() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  color: AppTheme.accentColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Voice Journal Tips',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildTipItem('Find a quiet space for better audio quality'),
            _buildTipItem('Speak clearly and at a natural pace'),
            _buildTipItem('Take pauses between thoughts'),
            _buildTipItem('Review and edit the transcription before saving'),
          ],
        ),
      ),
    );
  }

  Widget _buildTipItem(String tip) {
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
              color: AppTheme.accentColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyHistoryState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.book_outlined,
            size: 64,
            color: AppTheme.textLight,
          ),
          const SizedBox(height: 16),
          Text(
            'No journal entries yet',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start writing or recording your first entry',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textLight,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              _tabController.animateTo(0);
            },
            icon: const Icon(Icons.add),
            label: const Text('Create Entry'),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(JournalEntry entry) {
    return Card(
      child: InkWell(
        onTap: () => _viewJournalEntry(entry),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    entry.type == JournalType.voice ? Icons.mic : Icons.edit,
                    size: 16,
                    color: AppTheme.primaryColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      entry.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    _formatDate(entry.createdAt),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                entry.content,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (entry.tags.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: entry.tags.take(3).map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
              if (entry.type == JournalType.voice && entry.duration != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: AppTheme.textLight,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${entry.duration}s',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textLight,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _toggleRecording() {
    setState(() {
      if (_isRecording) {
        // Stop recording
        _isRecording = false;
        _isProcessing = true;
        
        // Simulate processing and transcription
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              _isProcessing = false;
              _mockTranscription = 'Today was a really good day. I woke up feeling refreshed and motivated. I managed to complete all my tasks at work and even had time for a nice walk in the park. I\'m feeling grateful for the beautiful weather and the positive energy I had throughout the day. I think maintaining this routine is really helping my mental health.';
              _recordingDuration = 0.0;
            });
          }
        });
      } else {
        // Start recording
        _isRecording = true;
        _recordingDuration = 0.0;
        
        // Simulate recording timer
        _startRecordingTimer();
      }
    });
  }

  void _startRecordingTimer() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_isRecording && mounted) {
        setState(() {
          _recordingDuration += 0.1;
        });
        _startRecordingTimer();
      }
    });
  }

  void _saveTextJournal() {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in both title and content'),
          backgroundColor: AppTheme.warningColor,
        ),
      );
      return;
    }

    final entry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text,
      content: _contentController.text,
      tags: List.from(_selectedTags),
      type: JournalType.text,
      createdAt: DateTime.now(),
    );

    setState(() {
      _journalHistory.insert(0, entry);
      _titleController.clear();
      _contentController.clear();
      _selectedTags.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Journal entry saved successfully!'),
        backgroundColor: AppTheme.successColor,
      ),
    );

    // Switch to history tab
    _tabController.animateTo(2);
  }

  void _saveVoiceJournal() {
    if (_mockTranscription.isEmpty) return;

    final entry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Voice Entry - ${_formatDate(DateTime.now())}',
      content: _mockTranscription,
      tags: [], // Could add automatic tag detection here
      type: JournalType.voice,
      createdAt: DateTime.now(),
      duration: _recordingDuration.round(),
    );

    setState(() {
      _journalHistory.insert(0, entry);
      _mockTranscription = '';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Voice journal saved successfully!'),
        backgroundColor: AppTheme.successColor,
      ),
    );

    // Switch to history tab
    _tabController.animateTo(2);
  }

  void _viewJournalEntry(JournalEntry entry) {
    // TODO: Navigate to detailed view or show dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(entry.title),
        content: SingleChildScrollView(
          child: Text(entry.content),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          if (entry.type == JournalType.text)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // TODO: Edit functionality
              },
              child: const Text('Edit'),
            ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

enum JournalType { text, voice }

class JournalEntry {
  final String id;
  final String title;
  final String content;
  final List<String> tags;
  final JournalType type;
  final DateTime createdAt;
  final int? duration; // in seconds for voice entries

  JournalEntry({
    required this.id,
    required this.title,
    required this.content,
    required this.tags,
    required this.type,
    required this.createdAt,
    this.duration,
  });
}
