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
      'files': Icons.folder,
      'document': Icons.description,
      'file': Icons.folder,
      'chat': Icons.chat,
      'messages': Icons.message,
      'message': Icons.message,
      'meetings': Icons.videocam,
      'meeting': Icons.videocam,
      'video': Icons.videocam,
      'profile': Icons.person,
      'user': Icons.person,
      'account': Icons.person,
      'settings': Icons.settings,
      'more': Icons.more_horiz,
      'analysis': Icons.analytics,
      'report': Icons.assessment,
      'share': Icons.share,
      'download': Icons.download,
      'upload': Icons.upload,
      'star': Icons.star,
      'bookmark': Icons.bookmark,
      'heart': Icons.favorite,
      'notification': Icons.notifications,
    };

    return iconMap[iconString.toLowerCase()] ?? Icons.dashboard;
  }

  Color _getBadgeColor(String? badge) {
    if (badge == null) return Colors.transparent;
    
    switch (badge.toUpperCase()) {
      case 'NEW':
        return Colors.green;
      case 'HOT':
        return Colors.red;
      case 'POPULAR':
        return Colors.blue;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).primaryColor.withValues(alpha: 0.1),
                Theme.of(context).primaryColor.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Icon
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        _getIconFromString(feature.icon),
                        color: Theme.of(context).primaryColor,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Label and Description
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          feature.label,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          feature.description,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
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
                  top: 8,
                  right: 8,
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
      ),
    );
  }
}
