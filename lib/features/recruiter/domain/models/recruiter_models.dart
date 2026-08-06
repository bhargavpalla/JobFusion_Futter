import 'package:equatable/equatable.dart';

class RecruiterControls extends Equatable {
  const RecruiterControls({
    this.jobDescriptionText = '',
    this.uploadedJdFileName,
    this.topK = 20,
    this.maxSalary = '2000000',
    this.minExperienceYears = '2',
    this.location = 'Bengaluru',
  });

  final String jobDescriptionText;
  final String? uploadedJdFileName;
  final int topK;
  final String maxSalary;
  final String minExperienceYears;
  final String location;

  RecruiterControls copyWith({
    String? jobDescriptionText,
    String? uploadedJdFileName,
    bool clearUploadedJdFileName = false,
    int? topK,
    String? maxSalary,
    String? minExperienceYears,
    String? location,
  }) {
    return RecruiterControls(
      jobDescriptionText: jobDescriptionText ?? this.jobDescriptionText,
      uploadedJdFileName: clearUploadedJdFileName
          ? null
          : (uploadedJdFileName ?? this.uploadedJdFileName),
      topK: topK ?? this.topK,
      maxSalary: maxSalary ?? this.maxSalary,
      minExperienceYears: minExperienceYears ?? this.minExperienceYears,
      location: location ?? this.location,
    );
  }

  @override
  List<Object?> get props => [
        jobDescriptionText,
        uploadedJdFileName,
        topK,
        maxSalary,
        minExperienceYears,
        location,
      ];
}

class CandidateRankingItem extends Equatable {
  const CandidateRankingItem({
    required this.rank,
    required this.candidateName,
    required this.candidateId,
    required this.avatarInitial,
    required this.role,
    required this.yearsExperience,
    required this.currentSalary,
    required this.location,
    required this.email,
    required this.phone,
    required this.resumeSummary,
    required this.skillsMatchPercent,
    required this.resumeScore,
    required this.score,
  });

  final int rank;
  final String candidateName;
  final int candidateId;
  final String avatarInitial;
  final String role;
  final int yearsExperience;
  final int currentSalary;
  final String location;
  final String email;
  final String phone;
  final String resumeSummary;
  final int skillsMatchPercent;
  final int resumeScore;
  final double score;

  CandidateRankingItem copyWith({
    int? rank,
    int? skillsMatchPercent,
    double? score,
  }) {
    return CandidateRankingItem(
      rank: rank ?? this.rank,
      candidateName: candidateName,
      candidateId: candidateId,
      avatarInitial: avatarInitial,
      role: role,
      yearsExperience: yearsExperience,
      currentSalary: currentSalary,
      location: location,
      email: email,
      phone: phone,
      resumeSummary: resumeSummary,
      skillsMatchPercent: skillsMatchPercent ?? this.skillsMatchPercent,
      resumeScore: resumeScore,
      score: score ?? this.score,
    );
  }

  @override
  List<Object?> get props => [
        rank,
        candidateName,
        candidateId,
        avatarInitial,
        role,
        yearsExperience,
        currentSalary,
        location,
        email,
        phone,
        resumeSummary,
        skillsMatchPercent,
        resumeScore,
        score,
      ];
}

class RecruiterDashboardStats extends Equatable {
  const RecruiterDashboardStats({
    required this.candidatesScreened,
    required this.topMatches,
    required this.avgMatchScorePercent,
    required this.hiringConfidencePercent,
  });

  final int candidatesScreened;
  final int topMatches;
  final int avgMatchScorePercent;
  final int hiringConfidencePercent;

  @override
  List<Object?> get props => [
        candidatesScreened,
        topMatches,
        avgMatchScorePercent,
        hiringConfidencePercent,
      ];
}

class RecruiterDashboardData extends Equatable {
  const RecruiterDashboardData({
    required this.controls,
    required this.stats,
    required this.rankedCandidates,
  });

  final RecruiterControls controls;
  final RecruiterDashboardStats stats;
  final List<CandidateRankingItem> rankedCandidates;

  @override
  List<Object?> get props => [controls, stats, rankedCandidates];
}

class RecruiterEnhanceResult extends Equatable {
  const RecruiterEnhanceResult({
    required this.rankings,
    required this.stats,
    required this.message,
  });

  final List<CandidateRankingItem> rankings;
  final RecruiterDashboardStats stats;
  final String message;

  @override
  List<Object?> get props => [rankings, stats, message];
}
