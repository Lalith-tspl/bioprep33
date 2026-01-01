import 'package:flutter/material.dart';
import '../models/research_hub_models.dart';
import '../widgets/research_paper_form.dart';
import '../widgets/research_paper_info_panel.dart';
import '../widgets/deep_research_form.dart';

class ResearchHubScreen extends StatefulWidget {
  const ResearchHubScreen({super.key});

  @override
  State<ResearchHubScreen> createState() => _ResearchHubScreenState();
}

class _ResearchHubScreenState extends State<ResearchHubScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Research Paper Settings
  ResearchPaperSettings _paperSettings = const ResearchPaperSettings(topic: '');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _updatePaperSettings(ResearchPaperSettings newSettings) {
    setState(() {
      _paperSettings = newSettings;
    });
  }

  void _generateResearchPaper() {
    if (_paperSettings.topic.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a research topic'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Generating research paper on "${_paperSettings.topic}"...',
              ),
            ),
          ],
        ),
      ),
    );

    // Simulate generation (frontend only)
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Research paper generation feature coming soon!'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D1B2A) : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF1B2838) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.analytics, color: primaryColor, size: 24),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Research Hub',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text(
                  'AI-powered research papers & comprehensive literature reviews',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: primaryColor,
              unselectedLabelColor: isDark
                  ? Colors.grey[400]
                  : Colors.grey[600],
              indicatorColor: primaryColor,
              indicatorWeight: 3,
              tabs: [
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.description, size: 20),
                      const SizedBox(width: 8),
                      const Text('Research Paper'),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.psychology, size: 20),
                      const SizedBox(width: 8),
                      const Text('Deep Research'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Research Paper Tab
          _buildResearchPaperTab(isDark),
          // Deep Research Tab
          _buildDeepResearchTab(isDark),
        ],
      ),
    );
  }

  Widget _buildResearchPaperTab(bool isDark) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use responsive layout based on screen width
        if (constraints.maxWidth >= 900) {
          // Desktop/Tablet: Side by side
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ResearchPaperForm(
                    settings: _paperSettings,
                    onSettingsChanged: _updatePaperSettings,
                    onGenerate: _generateResearchPaper,
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ResearchPaperInfoPanel(isDark: isDark),
                ),
              ),
            ],
          );
        } else {
          // Mobile: Stacked
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ResearchPaperForm(
                  settings: _paperSettings,
                  onSettingsChanged: _updatePaperSettings,
                  onGenerate: _generateResearchPaper,
                ),
                const SizedBox(height: 24),
                ResearchPaperInfoPanel(isDark: isDark),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildDeepResearchTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: DeepResearchForm(isDark: isDark),
    );
  }
}
