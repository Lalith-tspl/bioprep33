import 'package:flutter/material.dart';

class ResearchPaperInfoPanel extends StatelessWidget {
  final bool isDark;

  const ResearchPaperInfoPanel({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1B2838) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? primaryColor.withOpacity(0.3)
              : Colors.grey.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.description, size: 40, color: primaryColor),
          ),
          const SizedBox(height: 24),

          // Title
          Text(
            'Research Paper Generator',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            'Generate academic research papers with proper structure, citations, and references in your preferred citation style.',
            style: TextStyle(
              fontSize: 14,
              color: isDark ? Colors.grey[400] : Colors.grey[600],
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),

          // Features
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildFeatureItem(
                context,
                Icons.format_list_bulleted,
                'Structured Format',
                isDark,
              ),
              _buildFeatureItem(
                context,
                Icons.format_quote,
                'Proper Citations',
                isDark,
              ),
              _buildFeatureItem(
                context,
                Icons.medical_services,
                'PubMed Grounded',
                isDark,
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Additional Info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF0D1B2A)
                  : primaryColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: primaryColor.withOpacity(0.2)),
            ),
            child: Column(
              children: [
                _buildInfoRow(
                  Icons.check_circle,
                  'AI-powered research synthesis',
                  isDark,
                  primaryColor,
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  Icons.check_circle,
                  'Multiple citation formats supported',
                  isDark,
                  primaryColor,
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  Icons.check_circle,
                  'Comprehensive literature review',
                  isDark,
                  primaryColor,
                ),
                const SizedBox(height: 12),
                _buildInfoRow(
                  Icons.check_circle,
                  'Export to PDF, Word, or LaTeX',
                  isDark,
                  primaryColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(
    BuildContext context,
    IconData icon,
    String label,
    bool isDark,
  ) {
    final primaryColor = Theme.of(context).primaryColor;

    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: primaryColor, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.grey[300] : Colors.grey[700],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String text,
    bool isDark,
    Color primaryColor,
  ) {
    return Row(
      children: [
        Icon(icon, size: 18, color: primaryColor),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? Colors.grey[300] : Colors.grey[700],
            ),
          ),
        ),
      ],
    );
  }
}
