import 'package:flutter/material.dart';
import '../models/dashboard_models.dart';

class FeatureCard extends StatelessWidget {
  final DashboardFeature feature;
  final VoidCallback onTap;

  const FeatureCard({
    super.key,
    required this.feature,
    required this.onTap,
  });

  IconData _getIconFromString(String iconString) {
    final iconMap = {
      'research': Icons.search,
      'search': Icons.search,
      'documents': Icons.description,
      'files': Icons.folder_open_outlined,
      'document': Icons.description,
      'file': Icons.folder_open_outlined,
      'chat': Icons.chat_bubble_outline,
      'messages': Icons.message_outlined,
      'message': Icons.message_outlined,
      'meetings': Icons.videocam_outlined,
      'meeting': Icons.videocam_outlined,
      'video': Icons.videocam_outlined,
      'profile': Icons.person_outline,
      'user': Icons.person_outline,
      'account': Icons.person_outline,
      'settings': Icons.settings_outlined,
      'more': Icons.more_horiz,
      'analysis': Icons.insert_chart_outlined,
      'report': Icons.assessment_outlined,
      'share': Icons.share_outlined,
      'download': Icons.download_outlined,
      'upload': Icons.upload_outlined,
      'star': Icons.star_outline,
      'bookmark': Icons.bookmark_outline,
      'heart': Icons.favorite_outline,
      'notification': Icons.notifications_outlined,
      'groups': Icons.groups_outlined,
      'presentation': Icons.school_outlined,
      'school': Icons.school_outlined,
      'science': Icons.biotech_outlined,
      'biotech': Icons.biotech_outlined,
      'lab': Icons.science_outlined,
    };

    return iconMap[iconString.toLowerCase()] ?? Icons.dashboard_outlined;
  }

  Color _getFeatureColor() {
    if (feature.color != null && feature.color!.isNotEmpty) {
      try {
        String hexColor = feature.color!.replaceAll('#', '');
        if (hexColor.length == 6) {
          return Color(int.parse('FF$hexColor', radix: 16));
        }
      } catch (_) {}
    }
    return const Color(0xFF2196F3);
  }

  Color _getBadgeColor(String? badge) {
    if (badge == null) return Colors.transparent;
    
    switch (badge.toUpperCase()) {
      case 'NEW':
        return const Color(0xFF00BCD4); // Cyan
      case 'HOT':
        return const Color(0xFFE91E63); // Pink/Red
      case 'POPULAR':
        return const Color(0xFF4CAF50); // Green
      default:
        return const Color(0xFF2196F3); // Blue
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final featureColor = _getFeatureColor();
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon Container
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: featureColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getIconFromString(feature.icon),
                      color: featureColor,
                      size: 24,
                    ),
                  ),
                  const Spacer(),
                  // Label and Description
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        feature.label,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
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
                ],
              ),
            ),
            // Badge
            if (feature.badge != null)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getBadgeColor(feature.badge),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    feature.badge!.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
