import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../models/study_hub_models.dart';

class StudyFeaturesGrid extends StatelessWidget {
  final Function(StudyFeature) onFeatureTap;
  final bool isDark;

  const StudyFeaturesGrid({
    super.key,
    required this.onFeatureTap,
    required this.isDark,
  });

  IconData _getIconForFeature(String iconName) {
    switch (iconName) {
      case 'study_groups':
        return Icons.groups_outlined;
      case 'pdf_analysis':
        return Icons.insert_chart_outlined;
      case 'video_meetings':
        return Icons.videocam_outlined;
      case 'file_manager':
        return Icons.folder_open_outlined;
      case 'presentations':
        return Icons.school_outlined;
      case 'research_papers':
        return Icons.menu_book_outlined;
      case 'lab_research':
        return Icons.biotech_outlined;
      case 'case_studies':
        return Icons.description_outlined;
      case 'ai_chat':
        return Icons.chat_bubble_outline;
      case 'chat':
        return Icons.chat_bubble_outline;
      case 'quiz':
        return Icons.quiz_outlined;
      case 'flashcards':
        return Icons.layers_outlined;
      case 'evolution':
        return Icons.refresh;
      case 'analytics':
        return Icons.donut_small;
      case 'clinical':
        return Icons.medical_services_outlined;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            'Start a conversation with our specialized medical AI agents',
            style: TextStyle(
              fontSize: context.isMobile ? 13 : 14,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: context.responsive<int>(
              mobile: 2,
              tablet: 3,
              desktop: 4,
            ),
            crossAxisSpacing: context.isMobile ? 12 : 16,
            mainAxisSpacing: context.isMobile ? 12 : 16,
            childAspectRatio: context.responsive<double>(
              mobile: 0.9,
              tablet: 0.85,
              desktop: 0.9,
            ),
          ),
          itemCount: StudyFeature.features.length,
          itemBuilder: (context, index) {
            final feature = StudyFeature.features[index];
            return _buildFeatureCard(context, feature);
          },
        ),
      ],
    );
  }

  Widget _buildBadge(FeatureBadge badge) {
    if (badge == FeatureBadge.none) return const SizedBox.shrink();

    String text;
    Color backgroundColor;
    Color textColor = Colors.white;

    switch (badge) {
      case FeatureBadge.newBadge:
        text = 'NEW';
        backgroundColor = const Color(0xFF00BCD4); // Cyan
        break;
      case FeatureBadge.hot:
        text = 'HOT';
        backgroundColor = const Color(0xFFE91E63); // Pink
        break;
      case FeatureBadge.popular:
        text = 'POPULAR';
        backgroundColor = const Color(0xFF4CAF50); // Green
        break;
      default:
        return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, StudyFeature feature) {
    final featureColor = Color(feature.colorValue);
    final isMobile = context.isMobile;

    return GestureDetector(
      onTap: () => onFeatureTap(feature),
      child: Container(
        padding: EdgeInsets.all(isMobile ? 14 : 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? Colors.grey.withOpacity(0.15)
                : Colors.grey.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: featureColor.withOpacity(0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Top gradient accent
            Positioned(
              top: -14,
              left: -14,
              right: -14,
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      featureColor,
                      featureColor.withOpacity(0.5),
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Icon and Badge Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon Container
                    Container(
                      width: isMobile ? 44 : 48,
                      height: isMobile ? 44 : 48,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            featureColor.withOpacity(0.25),
                            featureColor.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _getIconForFeature(feature.iconName),
                        color: featureColor,
                        size: isMobile ? 22 : 24,
                      ),
                    ),
                    // Badge
                    _buildBadge(feature.badge),
                  ],
                ),
                const Spacer(),
                // Title
                Text(
                  feature.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: isMobile ? 14 : 15,
                    color: isDark ? Colors.white : Colors.black87,
                    letterSpacing: -0.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                // Description
                Text(
                  feature.description,
                  style: TextStyle(
                    fontSize: isMobile ? 11 : 12,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
