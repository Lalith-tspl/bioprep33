import 'package:flutter/material.dart';
import '../models/research_hub_models.dart';

class DeepResearchForm extends StatefulWidget {
  final bool isDark;

  const DeepResearchForm({super.key, required this.isDark});

  @override
  State<DeepResearchForm> createState() => _DeepResearchFormState();
}

class _DeepResearchFormState extends State<DeepResearchForm> {
  final TextEditingController _queryController = TextEditingController();
  int _depth = 3;
  Set<ResearchSource> _selectedSources = {ResearchSource.pubMed};

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  void _startDeepResearch() {
    if (_queryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a research query'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Starting deep research on "${_queryController.text}"...',
              ),
            ),
          ],
        ),
      ),
    );

    // Simulate research (frontend only)
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Deep research feature coming soon!'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Form Section
            Expanded(
              flex: isWide ? 5 : 1,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: widget.isDark ? const Color(0xFF1B2838) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: widget.isDark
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.psychology,
                            color: primaryColor,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Deep Research',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: widget.isDark
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                              Text(
                                'Comprehensive literature review & analysis',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: widget.isDark
                                      ? Colors.grey[400]
                                      : Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Research Query
                    Text(
                      'Research Query',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: widget.isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _queryController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText:
                            'e.g., What are the latest developments in mRNA vaccine technology?',
                        hintStyle: TextStyle(
                          color: widget.isDark
                              ? Colors.grey[500]
                              : Colors.grey[400],
                        ),
                        filled: true,
                        fillColor: widget.isDark
                            ? const Color(0xFF0D1B2A)
                            : Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: widget.isDark
                                ? Colors.grey[700]!
                                : Colors.grey[300]!,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: widget.isDark
                                ? Colors.grey[700]!
                                : Colors.grey[300]!,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: primaryColor, width: 2),
                        ),
                      ),
                      style: TextStyle(
                        color: widget.isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Research Depth
                    Row(
                      children: [
                        Text(
                          'Research Depth: ',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: widget.isDark
                                ? Colors.white
                                : Colors.black87,
                          ),
                        ),
                        Text(
                          'Level $_depth',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: primaryColor,
                        inactiveTrackColor: widget.isDark
                            ? Colors.grey[700]
                            : Colors.grey[300],
                        thumbColor: primaryColor,
                        overlayColor: primaryColor.withOpacity(0.2),
                        trackHeight: 6,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 10,
                        ),
                      ),
                      child: Slider(
                        value: _depth.toDouble(),
                        min: 1,
                        max: 5,
                        divisions: 4,
                        onChanged: (value) {
                          setState(() {
                            _depth = value.toInt();
                          });
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Quick',
                            style: TextStyle(
                              fontSize: 12,
                              color: widget.isDark
                                  ? Colors.grey[500]
                                  : Colors.grey[600],
                            ),
                          ),
                          Text(
                            'Comprehensive',
                            style: TextStyle(
                              fontSize: 12,
                              color: widget.isDark
                                  ? Colors.grey[500]
                                  : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Research Sources
                    Text(
                      'Research Sources',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: widget.isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ResearchSource.values.map((source) {
                        final isSelected = _selectedSources.contains(source);
                        return FilterChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isSelected
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                                size: 18,
                                color: isSelected
                                    ? primaryColor
                                    : (widget.isDark
                                          ? Colors.grey[400]
                                          : Colors.grey[600]),
                              ),
                              const SizedBox(width: 6),
                              Text(source.name),
                            ],
                          ),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedSources.add(source);
                              } else {
                                _selectedSources.remove(source);
                              }
                            });
                          },
                          backgroundColor: widget.isDark
                              ? const Color(0xFF0D1B2A)
                              : Colors.grey[100],
                          selectedColor: primaryColor.withOpacity(0.2),
                          labelStyle: TextStyle(
                            color: widget.isDark
                                ? Colors.white
                                : Colors.black87,
                          ),
                          side: BorderSide(
                            color: isSelected
                                ? primaryColor
                                : (widget.isDark
                                      ? Colors.grey[700]!
                                      : Colors.grey[300]!),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),

                    // Start Research Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _startDeepResearch,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.psychology),
                            SizedBox(width: 8),
                            Text(
                              'Start Deep Research',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Info Panel (only on wide screens)
            if (isWide) ...[
              const SizedBox(width: 24),
              Expanded(flex: 4, child: _buildInfoPanel(primaryColor)),
            ],
          ],
        );
      },
    );
  }

  Widget _buildInfoPanel(Color primaryColor) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: widget.isDark ? const Color(0xFF1B2838) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: widget.isDark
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
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.psychology, size: 40, color: primaryColor),
          ),
          const SizedBox(height: 24),
          Text(
            'Deep Research Engine',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: widget.isDark ? Colors.white : Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'AI-powered comprehensive literature review that analyzes multiple sources and synthesizes findings.',
            style: TextStyle(
              fontSize: 14,
              color: widget.isDark ? Colors.grey[400] : Colors.grey[600],
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          _buildFeatureRow(Icons.search, 'Multi-source search', primaryColor),
          const SizedBox(height: 12),
          _buildFeatureRow(Icons.auto_awesome, 'AI synthesis', primaryColor),
          const SizedBox(height: 12),
          _buildFeatureRow(Icons.timeline, 'Citation network', primaryColor),
          const SizedBox(height: 12),
          _buildFeatureRow(Icons.analytics, 'Trend analysis', primaryColor),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text, Color primaryColor) {
    return Row(
      children: [
        Icon(icon, size: 20, color: primaryColor),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: widget.isDark ? Colors.grey[300] : Colors.grey[700],
            ),
          ),
        ),
      ],
    );
  }
}
