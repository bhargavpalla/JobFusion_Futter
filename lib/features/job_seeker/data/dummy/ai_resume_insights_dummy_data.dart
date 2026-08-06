import '../../domain/models/dashboard_models.dart';

abstract class AiResumeInsightsDummyData {
  AiResumeInsightsDummyData._();

  static const AiResumeInsights insights = AiResumeInsights(
    missingSkills: MissingSkillsInsight(
      title: 'Missing Skills',
      subtitle: 'Add these to strengthen matches in your target roles.',
      skillChips: ['System Design', 'Kubernetes', 'GraphQL'],
    ),
    suggestedKeywords: SuggestedKeywordsInsight(
      title: 'Suggested Keywords',
      subtitle: 'Natural phrasing that boosts ATS and recruiter visibility.',
      keywordChips: [
        'Scalable architecture',
        'CI/CD',
        'Cross-functional collaboration',
        'Agile',
      ],
    ),
    strongSections: StrongSectionsInsight(
      title: 'Strong Sections',
      bulletPoints: [
        'Professional Experience',
        'Technical Skills',
        'Measurable achievements',
      ],
    ),
    improvementScore: ImprovementScoreInsight(
      title: 'Improvement Score',
      score: 83,
      scoreMax: 100,
      description:
          'Applying the suggestions above is projected to raise your match score and ATS readiness.',
    ),
  );
}
