import 'package:flutter/material.dart';

class NavItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final String key;
  final bool isNew;

  const NavItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.key,
    this.isNew = false,
  });
}

class SidebarNavigation extends StatelessWidget {
  final String currentRoute;
  final String userName;
  final String? userImage;
  final bool isUnlimited;
  final int credits;
  final int notificationCount;
  final VoidCallback onThemeToggle;
  final Function(String) onNavigate;
  final VoidCallback onLogout;

  const SidebarNavigation({
    super.key,
    required this.currentRoute,
    required this.userName,
    this.userImage,
    this.isUnlimited = false,
    this.credits = 0,
    this.notificationCount = 0,
    required this.onThemeToggle,
    required this.onNavigate,
    required this.onLogout,
  });

  static const List<NavItem> navItems = [
    NavItem(
      title: 'Home',
      subtitle: 'Dashboard',
      icon: Icons.home_outlined,
      iconColor: Color(0xFF3B82F6),
      key: 'home',
    ),
    NavItem(
      title: 'Study Material',
      subtitle: 'High-yield study material',
      icon: Icons.tune,
      iconColor: Color(0xFF8B5CF6),
      key: 'study_material',
    ),
    NavItem(
      title: 'Video Meetings',
      subtitle: 'Live sessions & meetings',
      icon: Icons.videocam_outlined,
      iconColor: Color(0xFFEF4444),
      key: 'video_meetings',
    ),
    NavItem(
      title: 'Groups',
      subtitle: 'Team collaboration',
      icon: Icons.groups_outlined,
      iconColor: Color(0xFF06B6D4),
      key: 'groups',
    ),
    NavItem(
      title: 'AI Avatar',
      subtitle: 'Exams, clinical practice & in-training',
      icon: Icons.smart_toy_outlined,
      iconColor: Color(0xFF10B981),
      key: 'ai_avatar',
    ),
    NavItem(
      title: 'Clinical AI Avatar',
      subtitle: 'Clinical reasoning & cases',
      icon: Icons.medical_services_outlined,
      iconColor: Color(0xFF10B981),
      key: 'clinical_avatar',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(right: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Column(
        children: [
          // Logo and Brand
          _buildHeader(),

          // Credits/Unlimited Badge
          _buildCreditsSection(),

          // Notifications
          _buildNotificationBadge(),

          // Theme Toggle
          _buildThemeToggle(),

          const SizedBox(height: 16),

          // Navigation Label
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  'NAVIGATION',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[500],
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.keyboard_arrow_up,
                  size: 16,
                  color: Colors.grey[500],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Navigation Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: navItems.length,
              itemBuilder: (context, index) {
                final item = navItems[index];
                final isSelected = currentRoute == item.key;
                return _buildNavItem(item, isSelected);
              },
            ),
          ),

          // User Profile
          _buildUserProfile(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(Icons.menu, color: Colors.grey[400], size: 22),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BioPrep.ai',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3B82F6),
                ),
              ),
              Text(
                'A product of Taurean Surgical Private ...',
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCreditsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: isUnlimited
            ? const LinearGradient(
                colors: [Color(0xFF059669), Color(0xFF10B981)],
              )
            : null,
        color: isUnlimited ? null : const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.all_inclusive,
            color: isUnlimited ? Colors.white : const Color(0xFFF59E0B),
            size: 20,
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isUnlimited ? 'Unlimited' : '$credits Credits',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isUnlimited ? Colors.white : const Color(0xFF10B981),
                ),
              ),
              Text(
                isUnlimited ? 'Credits disabled' : 'Available balance',
                style: TextStyle(
                  fontSize: 11,
                  color: isUnlimited
                      ? Colors.white.withOpacity(0.8)
                      : Colors.grey[400],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationBadge() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Stack(
            children: [
              Icon(
                Icons.notifications_outlined,
                color: Colors.grey[400],
                size: 22,
              ),
              if (notificationCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '$notificationCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Text(
            'Notifications',
            style: TextStyle(fontSize: 14, color: Colors.grey[300]),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeToggle() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Text(
            'Change Theme',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF06B6D4),
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.dark_mode, size: 16, color: const Color(0xFF06B6D4)),
          const Spacer(),
          Switch(
            value: true,
            onChanged: (_) => onThemeToggle(),
            activeColor: const Color(0xFF06B6D4),
            activeTrackColor: const Color(0xFF06B6D4).withOpacity(0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(NavItem item, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onNavigate(item.key),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1E3A5F) : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isSelected
                  ? Border.all(color: const Color(0xFF3B82F6).withOpacity(0.3))
                  : null,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: item.iconColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.icon, color: item.iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: isSelected ? Colors.white : Colors.grey[300],
                        ),
                      ),
                      Text(
                        item.subtitle,
                        style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserProfile() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  userName.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: onLogout,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.logout, size: 18, color: Colors.grey[400]),
                  const SizedBox(width: 10),
                  Text(
                    'Logout',
                    style: TextStyle(fontSize: 13, color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Mobile Drawer version
class MobileSidebarDrawer extends StatelessWidget {
  final String currentRoute;
  final String userName;
  final String? userImage;
  final bool isUnlimited;
  final int credits;
  final int notificationCount;
  final VoidCallback onThemeToggle;
  final Function(String) onNavigate;
  final VoidCallback onLogout;

  const MobileSidebarDrawer({
    super.key,
    required this.currentRoute,
    required this.userName,
    this.userImage,
    this.isUnlimited = false,
    this.credits = 0,
    this.notificationCount = 0,
    required this.onThemeToggle,
    required this.onNavigate,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF0F172A),
      child: SidebarNavigation(
        currentRoute: currentRoute,
        userName: userName,
        userImage: userImage,
        isUnlimited: isUnlimited,
        credits: credits,
        notificationCount: notificationCount,
        onThemeToggle: onThemeToggle,
        onNavigate: (route) {
          Navigator.pop(context); // Close drawer
          onNavigate(route);
        },
        onLogout: () {
          Navigator.pop(context);
          onLogout();
        },
      ),
    );
  }
}
