/// Research Hub data models

enum AcademicLevel {
  highSchool('High School'),
  undergraduate('Undergraduate'),
  graduate('Graduate'),
  doctoral('Doctoral'),
  professional('Professional');

  final String label;
  const AcademicLevel(this.label);
}

enum CitationStyle {
  apa('APA'),
  mla('MLA'),
  chicago('Chicago'),
  harvard('Harvard'),
  ieee('IEEE'),
  vancouver('Vancouver'),
  ama('AMA');

  final String label;
  const CitationStyle(this.label);
}

enum ResearchSource {
  pubMed('PubMed', 'Medical Research'),
  googleScholar('Google Scholar', 'Academic Papers'),
  semanticScholar('Semantic Scholar', 'AI-Powered Research'),
  arxiv('arXiv', 'Preprints & Open Access'),
  crossRef('CrossRef', 'DOI Database'),
  openAlex('OpenAlex', 'Open Research Data');

  final String name;
  final String description;
  const ResearchSource(this.name, this.description);
}

class ResearchPaperSettings {
  final String topic;
  final AcademicLevel academicLevel;
  final CitationStyle citationStyle;
  final int targetLength;
  final Set<ResearchSource> selectedSources;

  const ResearchPaperSettings({
    required this.topic,
    this.academicLevel = AcademicLevel.graduate,
    this.citationStyle = CitationStyle.apa,
    this.targetLength = 3000,
    this.selectedSources = const {ResearchSource.pubMed},
  });

  ResearchPaperSettings copyWith({
    String? topic,
    AcademicLevel? academicLevel,
    CitationStyle? citationStyle,
    int? targetLength,
    Set<ResearchSource>? selectedSources,
  }) {
    return ResearchPaperSettings(
      topic: topic ?? this.topic,
      academicLevel: academicLevel ?? this.academicLevel,
      citationStyle: citationStyle ?? this.citationStyle,
      targetLength: targetLength ?? this.targetLength,
      selectedSources: selectedSources ?? this.selectedSources,
    );
  }
}

class DeepResearchSettings {
  final String query;
  final int depth;
  final Set<ResearchSource> selectedSources;

  const DeepResearchSettings({
    required this.query,
    this.depth = 3,
    this.selectedSources = const {ResearchSource.pubMed},
  });
}
