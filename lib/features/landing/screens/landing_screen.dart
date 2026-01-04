import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Column(
        children: [
          _buildNavBar(context, isMobile),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeroSection(context, isMobile, isTablet),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavBar(BuildContext context, bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.withOpacity(0.1),
          ),
        ),
      ),
      child: Row(
        children: [
          // Logo
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF06B6D4), Color(0xFF8B5CF6)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'BioPrep.ai',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Nav Links (desktop only - hide on smaller screens)
          if (MediaQuery.of(context).size.width > 1100) ...[
            _navLink('Features'),
            _navLink('Exam prep', icon: Icons.play_circle_outline),
            _navLink('Exams', icon: Icons.check_box_outlined),
            _navLink('Performance', icon: Icons.bar_chart),
            _navLink('AI Avatars', icon: Icons.smart_toy_outlined),
            _navLink('Groups', icon: Icons.groups_outlined),
            _navLink('Video', icon: Icons.videocam_outlined),
            _navLink('Pricing'),
            const SizedBox(width: 24),
          ],
          // Action buttons
          if (!isMobile)
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/dashboard');
              },
              child: const Text(
                'Go to dashboard',
                style: TextStyle(color: Colors.white),
              ),
            ),
          const SizedBox(width: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF06B6D4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              child: Text(
                isMobile ? 'Sign in' : 'Sign out',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          if (isMobile) ...[
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                // Show mobile menu
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _navLink(String text, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.grey[400], size: 16),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, bool isMobile, bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: isMobile ? 40 : 80,
      ),
      child: isMobile || isTablet
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroText(context, isMobile),
                const SizedBox(height: 40),
                _buildFeatureCards(context, isMobile),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: _buildHeroText(context, isMobile),
                ),
                const SizedBox(width: 60),
                Expanded(
                  flex: 4,
                  child: _buildFeatureCards(context, isMobile),
                ),
              ],
            ),
    );
  }

  Widget _buildHeroText(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your AI co-pilot for',
          style: TextStyle(
            color: Colors.white,
            fontSize: isMobile ? 32 : 48,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          children: [
            _gradientText('USMLE', const Color(0xFF06B6D4), isMobile),
            Text(
              '.',
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 32 : 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            _gradientText('NEET-PG', const Color(0xFF8B5CF6), isMobile),
            Text(
              '.',
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 32 : 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            _gradientText('FMGE', const Color(0xFFEC4899), isMobile),
            Text(
              '.',
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 32 : 48,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        _gradientText('NEET-SS', const Color(0xFFEC4899), isMobile),
        const SizedBox(height: 8),
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFFEC4899),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'BioPrep.ai is built for medical students preparing for competitive entrance exams. Get AI-guided, personalized study plans and interactive quizzes that dynamically adjust to your performance.',
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: isMobile ? 14 : 16,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _actionButton(
              context,
              'Start exam prep',
              isPrimary: true,
              onTap: () => Navigator.pushNamed(context, '/dashboard'),
            ),
            _actionButton(
              context,
              'Try AI Avatar',
              onTap: () => Navigator.pushNamed(context, '/dashboard'),
            ),
            _actionButton(
              context,
              'Join Groups',
              onTap: () => Navigator.pushNamed(context, '/dashboard'),
            ),
            _actionButton(
              context,
              'Pricing & Credits',
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _gradientText(String text, Color color, bool isMobile) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: [color, color.withOpacity(0.8)],
      ).createShader(bounds),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: isMobile ? 32 : 48,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _actionButton(
    BuildContext context,
    String text, {
    bool isPrimary = false,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: isPrimary ? const Color(0xFF06B6D4) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isPrimary
                ? null
                : Border.all(color: Colors.grey.withOpacity(0.3)),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isPrimary ? Colors.white : Colors.grey[300],
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCards(BuildContext context, bool isMobile) {
    return Column(
      children: [
        _featureCard(
          icon: Icons.school_outlined,
          iconColor: const Color(0xFF06B6D4),
          title: 'Supported exams',
          subtitle: 'USMLE • NEET-PG • FMGE • NEET-SS',
          chips: ['USMLE', 'NEET-PG', 'FMGE', 'NEET-SS'],
        ),
        const SizedBox(height: 16),
        _featureCard(
          icon: Icons.smart_toy_outlined,
          iconColor: const Color(0xFF8B5CF6),
          title: 'AI Avatar + Clinical AI Avatar',
          subtitle: 'AI-guided tutoring for concepts and clinical reasoning.',
        ),
        const SizedBox(height: 16),
        _featureCard(
          icon: Icons.groups_outlined,
          iconColor: const Color(0xFF06B6D4),
          title: 'Groups + Video Meetings',
          subtitle: 'Study together with chat, collaboration, and live sessions.',
        ),
        const SizedBox(height: 16),
        _featureCard(
          icon: Icons.folder_outlined,
          iconColor: const Color(0xFF64748B),
          title: 'Files + Personal Statement',
          subtitle: 'Keep materials organized and draft your personal statement.',
        ),
      ],
    );
  }

  Widget _featureCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    List<String>? chips,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (chips != null) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: chips.map((chip) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    chip,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}
