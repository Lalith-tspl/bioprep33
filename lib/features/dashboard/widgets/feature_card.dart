   import 'package:flutter/material.dart';
import '../models/dashboard_models.dart';

class FeatureCard extends StatefulWidget {
  final DashboardFeature feature;
  final VoidCallback onTap;

  const FeatureCard({super.key, required this.feature, required this.onTap});

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  IconData _getIconFromString(String iconString) {
    final iconMap = {
      // Study & Learning
      'study': Icons.school_outlined,
      'study_material': Icons.auto_stories_outlined,
      'materials': Icons.auto_stories_outlined,
      'slides': Icons.slideshow_outlined,
      'exam': Icons.quiz_outlined,
      'learn': Icons.menu_book_outlined,
      'tutor': Icons.psychology_outlined,

      // AI Features
      'ai_avatar': Icons.face_outlined,
      'avatar': Icons.face_outlined,
      'sarah': Icons.smart_toy_outlined,
      'clinical': Icons.medical_services_outlined,

      // Collaboration
      'groups': Icons.groups_outlined,
      'team': Icons.group_work_outlined,
      'meetings': Icons.videocam_outlined,
      'meeting': Icons.videocam_outlined,
      'video': Icons.videocam_outlined,

      // Documents & Files
      'documents': Icons.description,
      'files': Icons.folder_open_outlined,
      'document': Icons.description,
      'file': Icons.folder_open_outlined,

      // Communication
      'chat': Icons.chat_bubble_outline,
      'messages': Icons.message_outlined,
      'message': Icons.message_outlined,

      // User & Settings
      'profile': Icons.person_outline,
      'user': Icons.person_outline,
      'account': Icons.person_outline,
      'settings': Icons.settings_outlined,

      // Analytics
      'analysis': Icons.insert_chart_outlined,
      'report': Icons.assessment_outlined,

      // Actions
      'share': Icons.share_outlined,
      'download': Icons.download_outlined,
      'upload': Icons.upload_outlined,

      // Medical
      'science': Icons.biotech_outlined,
      'biotech': Icons.biotech_outlined,
      'lab': Icons.science_outlined,

      // Others
      'more': Icons.more_horiz,
      'star': Icons.star_outline,
      'bookmark': Icons.bookmark_outline,
      'heart': Icons.favorite_outline,
      'notification': Icons.notifications_outlined,
    };

    return iconMap[iconString.toLowerCase()] ?? Icons.dashboard_outlined;
  }

  Color _getFeatureColor() {
    if (widget.feature.color != null && widget.feature.color!.isNotEmpty) {
      try {
        String hexColor = widget.feature.color!.replaceAll('#', '');
        if (hexColor.length == 6) {
          return Color(int.parse('FF$hexColor', radix: 16));
        }
      } catch (_) {}
    }
    // Modern gradient-friendly colors
    final colors = [
      const Color(0xFF6366F1), // Indigo
      const Color(0xFF8B5CF6), // Violet
      const Color(0xFFEC4899), // Pink
      const Color(0xFF10B981), // Emerald
      const Color(0xFFF59E0B), // Amber
      const Color(0xFF3B82F6), // Blue
    ];
    return colors[widget.feature.label.hashCode % colors.length];
  }

  Color _getBadgeColor(String? badge) {
    if (badge == null) return Colors.transparent;

    switch (badge.toUpperCase()) {
      case 'NEW':
        return const Color(0xFF06B6D4); // Cyan
      case 'HOT':
        return const Color(0xFFEF4444); // Red
      case 'POPULAR':
        return const Color(0xFF10B981); // Emerald
      case 'PRO':
        return const Color(0xFF8B5CF6); // Violet
      default:
        return const Color(0xFF6366F1); // Indigo
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final featureColor = _getFeatureColor();
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: Matrix4.identity()..scale(_isPressed ? 0.97 : 1.0),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isPressed
                ? featureColor.withOpacity(0.5)
                : (isDark
                      ? Colors.grey.withOpacity(0.15)
                      : Colors.grey.withOpacity(0.1)),
            width: _isPressed ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _isPressed
                  ? featureColor.withOpacity(0.2)
                  : Colors.black.withOpacity(isDark ? 0.2 : 0.06),
              blurRadius: _isPressed ? 20 : 12,
              offset: Offset(0, _isPressed ? 8 : 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Gradient accent
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [featureColor, featureColor.withOpacity(0.5)],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(isMobile ? 14 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon Container
                  Container(
                    padding: EdgeInsets.all(isMobile ? 10 : 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          featureColor.withOpacity(0.2),
                          featureColor.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _getIconFromString(widget.feature.icon),
                      color: featureColor,
                      size: isMobile ? 22 : 24,
                    ),
                  ),
                  const Spacer(),
                  // Label and Description
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.feature.label,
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
                      Text(
                        widget.feature.description,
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
            // Badge
            if (widget.feature.badge != null)
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        _getBadgeColor(widget.feature.badge),
                        _getBadgeColor(widget.feature.badge).withOpacity(0.8),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: _getBadgeColor(
                          widget.feature.badge,
                        ).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    widget.feature.badge!.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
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
