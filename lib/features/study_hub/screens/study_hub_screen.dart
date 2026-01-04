import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../models/study_hub_models.dart';
import '../widgets/study_session_setup.dart';
import '../widgets/study_features_grid.dart';
import '../widgets/recent_sessions_widget.dart';
import 'study_session_screen.dart';

class StudyHubScreen extends StatefulWidget {
  const StudyHubScreen({super.key});

  @override
  State<StudyHubScreen> createState() => _StudyHubScreenState();
}

class _StudyHubScreenState extends State<StudyHubScreen> {
  // Mock recent sessions for UI
  final List<StudySession> _recentSessions = [
    StudySession(
      id: '1',
      topic: 'LIVER CIRRHOSIS',
      journey: StudyJourney.clinicalPractice,
      createdAt: DateTime.now(),
    ),
    StudySession(
      id: '2',
      topic: 'HEART FAILURE',
      journey: StudyJourney.examPrep,
      exam: ExamType.usmleStep1,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  void _startStudySession(StudyJourney journey, ExamType? exam, String topic) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            StudySessionScreen(topic: topic, journey: journey, exam: exam),
      ),
    );
  }

  void _openRecentSession(StudySession session) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StudySessionScreen(
          topic: session.topic,
          journey: session.journey,
          exam: session.exam,
        ),
      ),
    );
  }

  void _onFeatureTap(StudyFeature feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${feature.title} - Start a study session first!'),
        backgroundColor: Color(feature.colorValue),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D1B2A) : Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          // App Bar with Hero Header
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: isDark ? const Color(0xFF1B2838) : Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {},
            ),
            actions: [
              // Credits Display
              Container(
                margin: EdgeInsets.only(right: context.isMobile ? 8 : 12),
                padding: EdgeInsets.symmetric(
                  horizontal: context.isMobile ? 12 : 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      primaryColor.withOpacity(0.2),
                      const Color(0xFFEC4899).withOpacity(0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: primaryColor.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.toll, color: Color(0xFFF59E0B), size: 18),
                    const SizedBox(width: 6),
                    Text(
                      context.isMobile ? '100' : '100 Credits',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: context.isMobile ? 13 : 14,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              // Notifications
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No new notifications'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '1',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [
                            const Color(0xFF1B2838),
                            const Color(0xFF0D1B2A),
                          ]
                        : [
                            Colors.white,
                            Colors.grey[50]!,
                          ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const SizedBox(height: 60),
                      // Graduation Cap Icon
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF9C27B0), Color(0xFFE91E63)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF9C27B0).withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.school,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Title
                      Text(
                        'Medical Learning Hub',
                        style: TextStyle(
                          fontSize: context.isMobile ? 24 : 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Subtitle
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.isMobile ? 16 : 32,
                        ),
                        child: Text(
                          'AI-powered study companion for exams and core concepts. Generate quizzes, flashcards, and get interactive explanations.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: context.isMobile ? 13 : 14,
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                            height: 1.4,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Main Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(context.responsivePadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Start a New Study Session Card
                  StudySessionSetup(
                    onStartSession: _startStudySession,
                    isDark: isDark,
                  ),
                  SizedBox(height: context.isMobile ? 24 : 32),

                  // Study Features Section
                  _buildSectionHeader(
                    'Study Features',
                    'Powerful AI tools to enhance your learning',
                    isDark,
                    context,
                  ),
                  const SizedBox(height: 16),
                  StudyFeaturesGrid(onFeatureTap: _onFeatureTap, isDark: isDark),
                  SizedBox(height: context.isMobile ? 24 : 32),

                  // Recent Sessions
                  if (_recentSessions.isNotEmpty) ...[
                    _buildSectionHeader(
                      'Recent Sessions',
                      'Continue where you left off',
                      isDark,
                      context,
                    ),
                    const SizedBox(height: 16),
                    RecentSessionsWidget(
                      sessions: _recentSessions,
                      onSessionTap: _openRecentSession,
                      isDark: isDark,
                    ),
                    SizedBox(height: context.isMobile ? 24 : 32),
                  ],

                  // Quick Stats Cards
                  _buildQuickStats(isDark, primaryColor, context),
                  SizedBox(height: context.isMobile ? 24 : 32),

                  // Tips Section
                  _buildTipsCard(isDark),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    String subtitle,
    bool isDark,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: context.isMobile ? 18 : 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: context.isMobile ? 13 : 14,
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStats(bool isDark, Color primaryColor, BuildContext context) {
    final stats = [
      ('Total Sessions', '24', Icons.history, const Color(0xFF6366F1)),
      ('Study Hours', '18.5', Icons.timer, const Color(0xFFF59E0B)),
      ('Avg Score', '85%', Icons.trending_up, const Color(0xFF10B981)),
    ];

    if (context.isMobile) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  stats[0].$1,
                  stats[0].$2,
                  stats[0].$3,
                  stats[0].$4,
                  isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  stats[1].$1,
                  stats[1].$2,
                  stats[1].$3,
                  stats[1].$4,
                  isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildStatCard(
            stats[2].$1,
            stats[2].$2,
            stats[2].$3,
            stats[2].$4,
            isDark,
          ),
        ],
      );
    }

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: stat != stats.last ? 12 : 0,
            ),
            child: _buildStatCard(
              stat.$1,
              stat.$2,
              stat.$3,
              stat.$4,
              isDark,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1B2838) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTipsCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2196F3).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.white, size: 24),
              const SizedBox(width: 12),
              const Text(
                'Pro Tips',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTipItem('Be specific with topics for better AI responses'),
          _buildTipItem('Use spaced repetition for long-term retention'),
          _buildTipItem('Review analytics to identify weak areas'),
          _buildTipItem('Practice with clinical scenarios regularly'),
        ],
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: Colors.white70, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
