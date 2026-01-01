import 'package:flutter/material.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../research_hub/screens/research_hub_screen.dart';
import '../../study_hub/screens/study_hub_screen.dart';
import '../models/dashboard_models.dart';
import '../services/dashboard_service.dart';
import '../widgets/feature_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<DashboardResponse> _dashboardFuture;

  @override
  void initState() {
    super.initState();
    _dashboardFuture = DashboardService.fetchDashboard();
  }

  void _handleFeatureTap(DashboardFeature feature) {
    // Route to feature screen based on feature.key
    switch (feature.key.toLowerCase()) {
      case 'research':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ResearchHubScreen(),
          ),
        );
        break;
      case 'study':
      case 'learn':
      case 'tutor':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const StudyHubScreen(),
          ),
        );
        break;
      case 'documents':
      case 'files':
        _navigateToFeature('Documents');
        break;
      case 'chat':
      case 'messages':
        _navigateToFeature('Chat');
        break;
      case 'meetings':
      case 'video':
        _navigateToFeature('Meetings');
        break;
      case 'profile':
      case 'account':
        _navigateToFeature('Profile');
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${feature.label} feature coming soon')),
        );
    }
  }

  void _navigateToFeature(String featureName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FeatureScreen(featureName: featureName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BioDocsAI'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthController.logout();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              }
            },
          )
        ],
      ),
      body: FutureBuilder<DashboardResponse>(
        future: _dashboardFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            // Check for different error types
            final error = snapshot.error;
            String errorMessage = 'Failed to load dashboard';

            if (error is UnauthorizedException) {
              // Logout user and redirect to login
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/login',
                  (route) => false,
                );
              });
              errorMessage = error.toString();
            } else if (error is ServerException) {
              errorMessage = error.toString();
            } else if (error is NetworkException) {
              errorMessage = error.toString();
            } else {
              errorMessage = error.toString();
            }

            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Oops!',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try Again'),
                      onPressed: () {
                        setState(() {
                          _dashboardFuture = DashboardService.fetchDashboard();
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text('No data available'),
            );
          }

          final dashboard = snapshot.data!;

          if (dashboard.features.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.dashboard,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No features available',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Theme.of(context).primaryColor,
                        Theme.of(context).primaryColor.withValues(alpha: 0.7),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (dashboard.user.image != null)
                            CircleAvatar(
                              backgroundImage: NetworkImage(dashboard.user.image!),
                              radius: 32,
                            )
                          else
                            CircleAvatar(
                              radius: 32,
                              child: Text(
                                dashboard.user.name.isNotEmpty
                                    ? dashboard.user.name[0].toUpperCase()
                                    : '?',
                              ),
                            ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome, ${dashboard.user.name}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${dashboard.user.subscriptionPlan} • ${dashboard.user.credits} credits',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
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
                const SizedBox(height: 24),

                // Stats Section
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildStatCard(
                        context,
                        'Credits Used',
                        dashboard.stats.totalCreditsUsed.toString(),
                        Icons.paid,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        context,
                        'Documents',
                        dashboard.stats.totalDocumentsCreated.toString(),
                        Icons.description,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        context,
                        'Team Members',
                        dashboard.stats.totalGroupMembers.toString(),
                        Icons.group,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Features Header
                Text(
                  'Features',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Start a conversation with our specialized medical AI agents',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 16),

                // Features Grid - 3 columns
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: dashboard.features.length,
                  itemBuilder: (context, index) {
                    final feature = dashboard.features[index];
                    return FeatureCard(
                      feature: feature,
                      onTap: () => _handleFeatureTap(feature),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).primaryColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Theme.of(context).primaryColor,
            size: 24,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

// Placeholder feature screen
class FeatureScreen extends StatelessWidget {
  final String featureName;

  const FeatureScreen({
    super.key,
    required this.featureName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(featureName),
      ),
      body: Center(
        child: Text('$featureName feature screen'),
      ),
    );
  }
}
