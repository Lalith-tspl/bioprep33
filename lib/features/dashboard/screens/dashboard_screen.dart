import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../study_hub/screens/study_hub_screen.dart';
import '../../study_material/screens/study_material_screen.dart';
import '../../groups/screens/groups_screen.dart';
import '../../ai_avatar/screens/ai_avatar_screen.dart';
import '../models/dashboard_models.dart';
import '../services/dashboard_service.dart';
import '../widgets/feature_card.dart';
import '../widgets/sidebar_navigation.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Future<DashboardResponse> _dashboardFuture;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _dashboardFuture = DashboardService.fetchDashboard();
  }

  void _handleFeatureTap(DashboardFeature feature) {
    // Route to feature screen based on feature.key
    switch (feature.key.toLowerCase()) {
      case 'study':
      case 'learn':
      case 'tutor':
      case 'exam':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const StudyHubScreen()),
        );
        break;
      case 'study_material':
      case 'materials':
      case 'slides':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const StudyMaterialScreen()),
        );
        break;
      case 'groups':
      case 'team':
      case 'study_groups':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const GroupsScreen()),
        );
        break;
      case 'ai_avatar':
      case 'avatar':
      case 'sarah':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AIAvatarScreen()),
        );
        break;
      case 'meetings':
      case 'video':
      case 'video_meetings':
        _navigateToFeature('Video Meetings');
        break;
      case 'documents':
      case 'files':
      case 'file_manager':
      case 'pdf_analysis':
        _navigateToFeature('Documents');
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

  void _handleNavigation(String route) {
    switch (route) {
      case 'home':
        // Already on home
        break;
      case 'study_material':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const StudyMaterialScreen()),
        );
        break;
      case 'video_meetings':
        _navigateToFeature('Video Meetings');
        break;
      case 'groups':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const GroupsScreen()),
        );
        break;
      case 'ai_avatar':
      case 'clinical_avatar':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AIAvatarScreen()),
        );
        break;
    }
  }

  Future<void> _handleLogout() async {
    await AuthController.logout();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isDesktop = context.isDesktop;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFF0F172A),
      drawer: isMobile
          ? MobileSidebarDrawer(
              currentRoute: 'home',
              userName: 'User',
              onThemeToggle: () {},
              onNavigate: _handleNavigation,
              onLogout: _handleLogout,
            )
          : null,
      appBar: isMobile
          ? AppBar(
              backgroundColor: const Color(0xFF0F172A),
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              title: const Text(
                'BioPrep.ai',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: Colors.white,
                  ),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.white),
                  onPressed: _handleLogout,
                ),
              ],
            )
          : null,
      body: Row(
        children: [
          // Sidebar for desktop
          if (isDesktop)
            SidebarNavigation(
              currentRoute: 'home',
              userName: 'User',
              onThemeToggle: () {},
              onNavigate: _handleNavigation,
              onLogout: _handleLogout,
            ),
          // Main content
          Expanded(child: _buildDashboardContent()),
        ],
      ),
    );
  }

  Widget _buildDashboardContent() {
    return FutureBuilder<DashboardResponse>(
      future: _dashboardFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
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
          return const Center(child: Text('No data available'));
        }

        final dashboard = snapshot.data!;

        if (dashboard.features.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.dashboard, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No features available',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(context.responsivePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              Container(
                padding: EdgeInsets.all(context.isMobile ? 16 : 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF6366F1),
                      const Color(0xFF8B5CF6),
                      const Color(0xFFEC4899).withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    context.isMobile
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              if (dashboard.user.image != null)
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    dashboard.user.image!,
                                  ),
                                  radius: 40,
                                )
                              else
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.4),
                                      width: 2,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      dashboard.user.name.isNotEmpty
                                          ? dashboard.user.name[0].toUpperCase()
                                          : '?',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 16),
                              Text(
                                'Welcome back,',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                dashboard.user.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${dashboard.user.subscriptionPlan} • ${dashboard.user.credits} credits',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Row(
                            children: [
                              if (dashboard.user.image != null)
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    dashboard.user.image!,
                                  ),
                                  radius: 36,
                                )
                              else
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.4),
                                      width: 2,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      dashboard.user.name.isNotEmpty
                                          ? dashboard.user.name[0].toUpperCase()
                                          : '?',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome back,',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      dashboard.user.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: Colors.amber,
                                            size: 16,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            '${dashboard.user.subscriptionPlan} • ${dashboard.user.credits} credits',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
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
              context.isMobile
                  ? Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                context,
                                'Credits Used',
                                dashboard.stats.totalCreditsUsed.toString(),
                                Icons.paid,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                context,
                                'Documents',
                                dashboard.stats.totalDocumentsCreated
                                    .toString(),
                                Icons.description,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildStatCard(
                          context,
                          'Team Members',
                          dashboard.stats.totalGroupMembers.toString(),
                          Icons.group,
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            context,
                            'Credits Used',
                            dashboard.stats.totalCreditsUsed.toString(),
                            Icons.paid,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            context,
                            'Documents',
                            dashboard.stats.totalDocumentsCreated.toString(),
                            Icons.description,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            context,
                            'Team Members',
                            dashboard.stats.totalGroupMembers.toString(),
                            Icons.group,
                          ),
                        ),
                      ],
                    ),
              const SizedBox(height: 32),

              // Features Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Features',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'AI-powered tools for medical professionals',
                        style: TextStyle(fontSize: 13, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Features Grid - Responsive columns
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: context.responsive<int>(
                    mobile: 2,
                    tablet: 3,
                    desktop: 4,
                  ),
                  crossAxisSpacing: context.responsiveSpacing,
                  mainAxisSpacing: context.responsiveSpacing,
                  childAspectRatio: context.responsive<double>(
                    mobile: 0.9,
                    tablet: 0.85,
                    desktop: 0.9,
                  ),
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
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = {
      Icons.paid: const Color(0xFF10B981),
      Icons.description: const Color(0xFF6366F1),
      Icons.group: const Color(0xFFF59E0B),
    };
    final color = colors[icon] ?? Theme.of(context).primaryColor;

    return Container(
      padding: EdgeInsets.all(context.isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Placeholder feature screen
class FeatureScreen extends StatelessWidget {
  final String featureName;

  const FeatureScreen({super.key, required this.featureName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(featureName)),
      body: Center(child: Text('$featureName feature screen')),
    );
  }
}
