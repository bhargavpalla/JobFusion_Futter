import 'package:equatable/equatable.dart';

import '../../domain/models/recruiter_models.dart';

class RecruiterDashboardState extends Equatable {
  const RecruiterDashboardState({
    this.controls = const RecruiterControls(),
    this.stats = const RecruiterDashboardStats(
      candidatesScreened: 0,
      topMatches: 0,
      avgMatchScorePercent: 0,
      hiringConfidencePercent: 0,
    ),
    this.rankings = const [],
    this.selectedCandidate,
    this.isLoading = true,
    this.isRunningRanking = false,
    this.isEnhancingRanking = false,
    this.errorMessage,
    this.uploadStatusText,
    this.enhanceStatusText,
  });

  final RecruiterControls controls;
  final RecruiterDashboardStats stats;
  final List<CandidateRankingItem> rankings;
  final CandidateRankingItem? selectedCandidate;
  final bool isLoading;
  final bool isRunningRanking;
  final bool isEnhancingRanking;
  final String? errorMessage;
  final String? uploadStatusText;
  final String? enhanceStatusText;

  bool get isRankingBusy => isRunningRanking || isEnhancingRanking;

  RecruiterDashboardState copyWith({
    RecruiterControls? controls,
    RecruiterDashboardStats? stats,
    List<CandidateRankingItem>? rankings,
    CandidateRankingItem? selectedCandidate,
    bool clearSelectedCandidate = false,
    bool? isLoading,
    bool? isRunningRanking,
    bool? isEnhancingRanking,
    String? errorMessage,
    bool clearErrorMessage = false,
    String? uploadStatusText,
    bool clearUploadStatusText = false,
    String? enhanceStatusText,
    bool clearEnhanceStatusText = false,
  }) {
    return RecruiterDashboardState(
      controls: controls ?? this.controls,
      stats: stats ?? this.stats,
      rankings: rankings ?? this.rankings,
      selectedCandidate: clearSelectedCandidate
          ? null
          : (selectedCandidate ?? this.selectedCandidate),
      isLoading: isLoading ?? this.isLoading,
      isRunningRanking: isRunningRanking ?? this.isRunningRanking,
      isEnhancingRanking: isEnhancingRanking ?? this.isEnhancingRanking,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      uploadStatusText: clearUploadStatusText
          ? null
          : (uploadStatusText ?? this.uploadStatusText),
      enhanceStatusText: clearEnhanceStatusText
          ? null
          : (enhanceStatusText ?? this.enhanceStatusText),
    );
  }

  @override
  List<Object?> get props => [
        controls,
        stats,
        rankings,
        selectedCandidate,
        isLoading,
        isRunningRanking,
        isEnhancingRanking,
        errorMessage,
        uploadStatusText,
        enhanceStatusText,
      ];
}
