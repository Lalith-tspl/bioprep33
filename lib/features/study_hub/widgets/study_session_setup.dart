import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../models/study_hub_models.dart';

class StudySessionSetup extends StatefulWidget {
  final Function(StudyJourney journey, ExamType? exam, String topic)
  onStartSession;
  final bool isDark;

  const StudySessionSetup({
    super.key,
    required this.onStartSession,
    required this.isDark,
  });

  @override
  State<StudySessionSetup> createState() => _StudySessionSetupState();
}

class _StudySessionSetupState extends State<StudySessionSetup> {
  StudyJourney? _selectedJourney;
  ExamType? _selectedExam;
  final TextEditingController _topicController = TextEditingController();
  bool _examSkipped = false;

  @override
  void dispose() {
    _topicController.dispose();
    super.dispose();
  }

  bool get _needsExamSelection =>
      _selectedJourney == StudyJourney.examPrep && !_examSkipped;

  void _handleStartStudying() {
    if (_selectedJourney == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please choose your journey first'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_topicController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a topic'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    widget.onStartSession(
      _selectedJourney!,
      _selectedExam,
      _topicController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final isMobile = context.isMobile;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            widget.isDark ? const Color(0xFF1E293B) : Colors.white,
            widget.isDark
                ? const Color(0xFF1E293B).withOpacity(0.95)
                : Colors.white.withOpacity(0.95),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: widget.isDark
              ? const Color(0xFF6366F1).withOpacity(0.3)
              : Colors.grey.withOpacity(0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.1),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with gradient accent
          Container(
            padding: EdgeInsets.all(isMobile ? 20 : 24),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: widget.isDark
                      ? Colors.grey.withOpacity(0.15)
                      : Colors.grey.withOpacity(0.1),
                ),
              ),
            ),
            child: Row(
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
                const SizedBox(width: 14),
                Text(
                  'Start a New Study Session',
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 22,
                    fontWeight: FontWeight.bold,
                    color: widget.isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.all(isMobile ? 20 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Step 1: Choose your journey
                _buildStepHeader(
                  context,
                  1,
                  'Choose your journey',
                  'Pick what you\'re training for. This sets the tutor\'s style.',
                ),
                const SizedBox(height: 16),
                _buildJourneySelection(context),
                const SizedBox(height: 8),
                _buildExpandDivider(),
                const SizedBox(height: 16),

                // Step 2: Exam selection
                _buildStepHeader(
                  context,
                  2,
                  'Exam selection',
                  _needsExamSelection
                      ? 'Select your target exam.'
                      : 'Not required for this journey.',
                  trailing: !_needsExamSelection ? _buildSkippedBadge() : null,
                ),
                if (_needsExamSelection) ...[
                  const SizedBox(height: 16),
                  _buildExamSelection(context),
                ],
                const SizedBox(height: 8),
                _buildExpandDivider(),
                const SizedBox(height: 16),

                // Step 3: Enter a topic and start
                _buildStepHeader(
                  context,
                  3,
                  'Enter a topic and start',
                  'Be specific for best results (symptom, condition, guideline).',
                ),
                const SizedBox(height: 16),
                _buildTopicInputRow(context, primaryColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepHeader(
    BuildContext context,
    int step,
    String title,
    String subtitle, {
    Widget? trailing,
  }) {
    final isMobile = context.isMobile;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6366F1).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              '$step',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: isMobile ? 14 : 15,
                  color: widget.isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: isMobile ? 12 : 13,
                  color: widget.isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }

  Widget _buildSkippedBadge() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.check, size: 16, color: Colors.green[400]),
        const SizedBox(width: 4),
        Text(
          'Skipped',
          style: TextStyle(
            color: Colors.green[400],
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildJourneySelection(BuildContext context) {
    final isMobile = context.isMobile;

    if (isMobile) {
      // Stack vertically on mobile
      return Column(
        children: StudyJourney.values.map((journey) {
          final isSelected = _selectedJourney == journey;
          return Padding(
            padding: EdgeInsets.only(
              bottom: journey != StudyJourney.values.last ? 10 : 0,
            ),
            child: _buildJourneyCard(journey, isSelected),
          );
        }).toList(),
      );
    }

    return Row(
      children: StudyJourney.values.map((journey) {
        final isSelected = _selectedJourney == journey;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: journey != StudyJourney.values.last ? 12 : 0,
            ),
            child: _buildJourneyCard(journey, isSelected),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildJourneyCard(StudyJourney journey, bool isSelected) {
    final primaryColor = Theme.of(context).primaryColor;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedJourney = journey;
          if (journey != StudyJourney.examPrep) {
            _examSkipped = true;
            _selectedExam = null;
          } else {
            _examSkipped = false;
          }
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? primaryColor.withOpacity(0.1)
              : (widget.isDark ? const Color(0xFF0F172A) : Colors.grey[50]),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? primaryColor
                : (widget.isDark ? Colors.grey[700]! : Colors.grey[200]!),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            if (isSelected)
              Container(
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 14),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    journey.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: isSelected
                          ? primaryColor
                          : (widget.isDark ? Colors.white : Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    journey.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: widget.isDark
                          ? Colors.grey[400]
                          : Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamSelection(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ...ExamType.values.take(6).map((exam) {
          final isSelected = _selectedExam == exam;
          return ChoiceChip(
            label: Text(exam.name),
            selected: isSelected,
            onSelected: (selected) {
              setState(() {
                _selectedExam = selected ? exam : null;
              });
            },
            backgroundColor: widget.isDark
                ? const Color(0xFF0F172A)
                : Colors.grey[50],
            selectedColor: const Color(0xFF6366F1).withOpacity(0.2),
            labelStyle: TextStyle(
              color: isSelected
                  ? const Color(0xFF6366F1)
                  : (widget.isDark ? Colors.white : Colors.black87),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
            side: BorderSide(
              color: isSelected
                  ? const Color(0xFF6366F1)
                  : (widget.isDark ? Colors.grey[700]! : Colors.grey[300]!),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          );
        }),
        TextButton.icon(
          onPressed: () {
            setState(() {
              _examSkipped = true;
            });
          },
          icon: Icon(Icons.skip_next, size: 18, color: Colors.grey[500]),
          label: Text('Skip', style: TextStyle(color: Colors.grey[500])),
        ),
      ],
    );
  }

  Widget _buildExpandDivider() {
    return Center(
      child: Icon(
        Icons.keyboard_arrow_down,
        color: widget.isDark ? Colors.grey[600] : Colors.grey[400],
      ),
    );
  }

  Widget _buildTopicInputRow(BuildContext context, Color primaryColor) {
    final isMobile = context.isMobile;

    if (isMobile) {
      return Column(
        children: [
          TextField(
            controller: _topicController,
            decoration: InputDecoration(
              hintText: 'Enter a complaint/topic (e.g., chest pain, asthma)',
              hintStyle: TextStyle(
                color: widget.isDark ? Colors.grey[500] : Colors.grey[400],
                fontSize: 14,
              ),
              filled: true,
              fillColor: widget.isDark
                  ? const Color(0xFF0F172A)
                  : Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: widget.isDark ? Colors.grey[700]! : Colors.grey[200]!,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Color(0xFF6366F1),
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: widget.isDark ? Colors.grey[500] : Colors.grey[400],
              ),
            ),
            style: TextStyle(
              color: widget.isDark ? Colors.white : Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6366F1).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: _handleStartStudying,
                icon: const Icon(Icons.auto_awesome, size: 18),
                label: const Text('Start Studying'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _topicController,
            decoration: InputDecoration(
              hintText:
                  'Enter a complaint/topic (e.g., chest pain, hyponatremia, asthma exacerbation)',
              hintStyle: TextStyle(
                color: widget.isDark ? Colors.grey[500] : Colors.grey[400],
                fontSize: 14,
              ),
              filled: true,
              fillColor: widget.isDark
                  ? const Color(0xFF0F172A)
                  : Colors.grey[50],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: widget.isDark ? Colors.grey[700]! : Colors.grey[200]!,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Color(0xFF6366F1),
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: widget.isDark ? Colors.grey[500] : Colors.grey[400],
              ),
            ),
            style: TextStyle(
              color: widget.isDark ? Colors.white : Colors.black87,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6366F1).withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ElevatedButton.icon(
            onPressed: _handleStartStudying,
            icon: const Icon(Icons.auto_awesome, size: 18),
            label: const Text('Start Studying'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              shadowColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
