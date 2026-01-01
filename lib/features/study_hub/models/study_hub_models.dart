/// Study Hub data models

enum StudyJourney {
  examPrep(
    'Exam Prep',
    'USMLE, NEET-PG, FMGE, super specialty and more',
    'exam_prep',
  ),
  clinicalPractice(
    'Clinical Practice',
    'Differentials, workups, guidelines',
    'clinical_practice',
  ),
  residency(
    'Residency / In-training',
    'Case-based learning, viva style',
    'residency',
  );

  final String title;
  final String description;
  final String key;
  const StudyJourney(this.title, this.description, this.key);
}

enum ExamType {
  usmleStep1('USMLE Step 1', 'United States Medical Licensing Examination'),
  usmleStep2('USMLE Step 2 CK', 'Clinical Knowledge'),
  usmleStep3('USMLE Step 3', 'Final licensing examination'),
  neetPg('NEET-PG', 'National Eligibility cum Entrance Test'),
  fmge('FMGE', 'Foreign Medical Graduate Examination'),
  plab('PLAB', 'Professional and Linguistic Assessments Board'),
  mccqe('MCCQE', 'Medical Council of Canada Qualifying Examination'),
  amc('AMC', 'Australian Medical Council'),
  other('Other', 'Other medical examinations');

  final String name;
  final String description;
  const ExamType(this.name, this.description);
}

enum QuizDifficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard'),
  expert('Expert');

  final String label;
  const QuizDifficulty(this.label);
}

class StudySession {
  final String id;
  final String topic;
  final StudyJourney journey;
  final ExamType? exam;
  final DateTime createdAt;
  final DateTime? lastAccessedAt;

  const StudySession({
    required this.id,
    required this.topic,
    required this.journey,
    this.exam,
    required this.createdAt,
    this.lastAccessedAt,
  });
}

enum FeatureBadge {
  none,
  newBadge,
  hot,
  popular,
}

class StudyFeature {
  final String title;
  final String description;
  final String iconName;
  final int colorValue;
  final String key;
  final FeatureBadge badge;

  const StudyFeature({
    required this.title,
    required this.description,
    required this.iconName,
    required this.colorValue,
    required this.key,
    this.badge = FeatureBadge.none,
  });

  static const List<StudyFeature> features = [
    // Row 1
    StudyFeature(
      title: 'Study Groups',
      description: 'Create groups to chat, share documents, live stream & collaborate',
      iconName: 'study_groups',
      colorValue: 0xFF9C27B0, // Purple
      key: 'study_groups',
      badge: FeatureBadge.newBadge,
    ),
    StudyFeature(
      title: 'PDF Analysis & Articles',
      description: 'Upload PDFs, get AI analysis, generate research articles & export',
      iconName: 'pdf_analysis',
      colorValue: 0xFF2196F3, // Blue
      key: 'pdf_analysis',
      badge: FeatureBadge.newBadge,
    ),
    StudyFeature(
      title: 'Video Meetings',
      description: 'HIPAA-ready video conferencing for CME, grand rounds & telemedicine',
      iconName: 'video_meetings',
      colorValue: 0xFFE91E63, // Pink/Red
      key: 'video_meetings',
      badge: FeatureBadge.hot,
    ),
    // Row 2
    StudyFeature(
      title: 'File Manager',
      description: 'Organize and manage all your research documents securely',
      iconName: 'file_manager',
      colorValue: 0xFFFF9800, // Orange
      key: 'file_manager',
    ),
    StudyFeature(
      title: 'Create Presentations',
      description: 'Generate professional medical presentations with AI',
      iconName: 'presentations',
      colorValue: 0xFF00BCD4, // Cyan
      key: 'presentations',
    ),
    StudyFeature(
      title: 'Research Papers',
      description: 'Write academic papers with citations and references',
      iconName: 'research_papers',
      colorValue: 0xFF9C27B0, // Purple
      key: 'research_papers',
    ),
    // Row 3
    StudyFeature(
      title: 'Lab & Research',
      description: 'Access lab protocols, research tools and scientific methods',
      iconName: 'lab_research',
      colorValue: 0xFF4CAF50, // Green
      key: 'lab_research',
    ),
    StudyFeature(
      title: 'Case Studies',
      description: 'Explore real clinical case studies with detailed analysis',
      iconName: 'case_studies',
      colorValue: 0xFFFF9800, // Orange
      key: 'case_studies',
      badge: FeatureBadge.popular,
    ),
    StudyFeature(
      title: 'AI Chat Assistant',
      description: 'Start a conversation with our specialized medical AI agents',
      iconName: 'ai_chat',
      colorValue: 0xFF2196F3, // Blue
      key: 'ai_chat',
    ),
  ];
}

class QuickAction {
  final String title;
  final String subtitle;
  final String iconName;
  final int colorValue;
  final String key;

  const QuickAction({
    required this.title,
    required this.subtitle,
    required this.iconName,
    required this.colorValue,
    required this.key,
  });

  static const List<QuickAction> actions = [
    QuickAction(
      title: 'Explain key concepts',
      subtitle: 'Build your foundation',
      iconName: 'book',
      colorValue: 0xFF2196F3,
      key: 'explain',
    ),
    QuickAction(
      title: 'High-yield points',
      subtitle: 'Exam-focused recall',
      iconName: 'bolt',
      colorValue: 0xFF4CAF50,
      key: 'high_yield',
    ),
    QuickAction(
      title: 'Mnemonics',
      subtitle: 'Memorize faster',
      iconName: 'stars',
      colorValue: 0xFFE91E63,
      key: 'mnemonics',
    ),
  ];
}
