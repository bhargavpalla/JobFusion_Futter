class JobMatch {
  const JobMatch({
    required this.id,
    required this.rank,
    required this.title,
    required this.tags,
    required this.matchPercent,
    required this.detailBullets,
  });

  final String id;
  final int rank;
  final String title;
  final List<String> tags;
  final int matchPercent;
  final List<String> detailBullets;
}

class DashboardStats {
  const DashboardStats({
    required this.topMatchPercent,
    required this.rankedJobCount,
    required this.resumeAtsScore,
    required this.salaryFitLabel,
  });

  final int topMatchPercent;
  final int rankedJobCount;
  final int resumeAtsScore;
  final String salaryFitLabel;
}

class ResumeUploadResponse {
  const ResumeUploadResponse({
    required this.fileName,
    required this.parsedSuccessfully,
    this.message,
  });

  final String fileName;
  final bool parsedSuccessfully;
  final String? message;
}

class FeedbackRequest {
  const FeedbackRequest({
    required this.jobMatchId,
    required this.rating,
    this.comment,
  });

  final String jobMatchId;
  final double rating;
  final String? comment;
}

class JobRankingEntry {
  const JobRankingEntry({
    required this.rank,
    required this.jobTitle,
    required this.score,
  });

  final int rank;
  final String jobTitle;
  final double score;
}

class MissingSkillsInsight {
  const MissingSkillsInsight({
    required this.title,
    required this.subtitle,
    required this.skillChips,
  });

  final String title;
  final String subtitle;
  final List<String> skillChips;
}

class SuggestedKeywordsInsight {
  const SuggestedKeywordsInsight({
    required this.title,
    required this.subtitle,
    required this.keywordChips,
  });

  final String title;
  final String subtitle;
  final List<String> keywordChips;
}

class StrongSectionsInsight {
  const StrongSectionsInsight({
    required this.title,
    required this.bulletPoints,
  });

  final String title;
  final List<String> bulletPoints;
}

class ImprovementScoreInsight {
  const ImprovementScoreInsight({
    required this.title,
    required this.score,
    required this.scoreMax,
    required this.description,
  });

  final String title;
  final int score;
  final int scoreMax;
  final String description;
}

class AiResumeInsights {
  const AiResumeInsights({
    required this.missingSkills,
    required this.suggestedKeywords,
    required this.strongSections,
    required this.improvementScore,
  });

  final MissingSkillsInsight missingSkills;
  final SuggestedKeywordsInsight suggestedKeywords;
  final StrongSectionsInsight strongSections;
  final ImprovementScoreInsight improvementScore;
}
