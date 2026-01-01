import 'package:flutter/material.dart';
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
              fontSize: 14,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
            ),
          ),
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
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

    return GestureDetector(
      onTap: () => onFeatureTap(feature),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1B2838) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark
                ? Colors.grey.withOpacity(0.2)
                : Colors.grey.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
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
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: featureColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getIconForFeature(feature.iconName),
                    color: featureColor,
                    size: 24,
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
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: isDark ? Colors.white : Colors.black87,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            // Description
            Text(
              feature.description,
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
