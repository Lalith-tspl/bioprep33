import 'package:flutter/material.dart';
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

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            widget.isDark ? const Color(0xFF1B2838) : Colors.white,
            widget.isDark
                ? const Color(0xFF1B2838).withOpacity(0.95)
                : Colors.white.withOpacity(0.95),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: widget.isDark
              ? Colors.purple.withOpacity(0.3)
              : Colors.grey.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with gradient accent
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: widget.isDark
                      ? Colors.grey.withOpacity(0.2)
                      : Colors.grey.withOpacity(0.1),
                ),
              ),
            ),
            child: Text(
              'Start a New Study Session',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: widget.isDark ? Colors.white : Colors.black87,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Step 1: Choose your journey
                _buildStepHeader(
                  1,
                  'Choose your journey',
                  'Pick what you\'re training for. This sets the tutor\'s style.',
                ),
                const SizedBox(height: 16),
                _buildJourneySelection(),
                const SizedBox(height: 8),
                _buildExpandDivider(),
                const SizedBox(height: 16),

                // Step 2: Exam selection
                _buildStepHeader(
                  2,
                  'Exam selection',
                  _needsExamSelection
                      ? 'Select your target exam.'
                      : 'Not required for this journey.',
                  trailing: !_needsExamSelection ? _buildSkippedBadge() : null,
                ),
                if (_needsExamSelection) ...[
                  const SizedBox(height: 16),
                  _buildExamSelection(),
                ],
                const SizedBox(height: 8),
                _buildExpandDivider(),
                const SizedBox(height: 16),

                // Step 3: Enter a topic and start
                _buildStepHeader(
                  3,
                  'Enter a topic and start',
                  'Be specific for best results (symptom, condition, guideline, vignette).',
                ),
                const SizedBox(height: 16),
                _buildTopicInputRow(primaryColor),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepHeader(
    int step,
    String title,
    String subtitle, {
    Widget? trailing,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF9C27B0), Color(0xFFE91E63)],
            ),
            borderRadius: BorderRadius.circular(14),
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
                  fontSize: 15,
                  color: widget.isDark ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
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

  Widget _buildJourneySelection() {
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
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: widget.isDark ? const Color(0xFF0D1B2A) : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).primaryColor
                : (widget.isDark ? Colors.grey[700]! : Colors.grey[300]!),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              journey.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: widget.isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              journey.description,
              style: TextStyle(
                fontSize: 12,
                color: widget.isDark ? Colors.grey[400] : Colors.grey[600],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExamSelection() {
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
                ? const Color(0xFF0D1B2A)
                : Colors.grey[100],
            selectedColor: Theme.of(context).primaryColor.withOpacity(0.3),
            labelStyle: TextStyle(
              color: widget.isDark ? Colors.white : Colors.black87,
              fontSize: 13,
            ),
            side: BorderSide(
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : (widget.isDark ? Colors.grey[700]! : Colors.grey[300]!),
            ),
          );
        }),
        TextButton(
          onPressed: () {
            setState(() {
              _examSkipped = true;
            });
          },
          child: Text('Skip', style: TextStyle(color: Colors.grey[500])),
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

  Widget _buildTopicInputRow(Color primaryColor) {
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
                  ? const Color(0xFF0D1B2A)
                  : Colors.grey[100],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
            ),
            style: TextStyle(
              color: widget.isDark ? Colors.white : Colors.black87,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF9C27B0), Color(0xFFE91E63)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ElevatedButton.icon(
            onPressed: _handleStartStudying,
            icon: const Icon(Icons.auto_awesome, size: 18),
            label: const Text('Start Studying'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              shadowColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
