import 'package:equatable/equatable.dart';

import '../../domain/models/dashboard_models.dart';
import 'dashboard_event.dart';

class DashboardState extends Equatable {
  const DashboardState({
    this.resumePhase = ResumeUploadPhase.success,
    this.resumeFileName = 'bhargav_4yrs.pdf',
    this.resumeErrorMessage,
    this.resumeSuccessMessage = 'Resume parsed successfully',
    this.isMatchEngineBusy = false,
    this.dashboardStats,
    this.statsLoading = true,
    this.statsError,
    this.selectedTab = DashboardTab.jobMatches,
    this.jobMatches = const [],
    this.recommendationsLoading = true,
    this.recommendationsError,
    this.expandedJobIds = const {},
    this.jobRatings = const {},
    this.feedbackSubmittedIds = const {},
    this.feedbackSubmittingJobId,
    this.feedbackError,
    this.transientBanner,
  });

  final ResumeUploadPhase resumePhase;
  final String resumeFileName;
  final String? resumeErrorMessage;
  final String? resumeSuccessMessage;
  final bool isMatchEngineBusy;
  final DashboardStats? dashboardStats;
  final bool statsLoading;
  final String? statsError;
  final DashboardTab selectedTab;
  final List<JobMatch> jobMatches;
  final bool recommendationsLoading;
  final String? recommendationsError;
  final Set<String> expandedJobIds;
  final Map<String, int> jobRatings;
  final Set<String> feedbackSubmittedIds;
  final String? feedbackSubmittingJobId;
  final String? feedbackError;
  final String? transientBanner;

  DashboardState copyWith({
    ResumeUploadPhase? resumePhase,
    String? resumeFileName,
    String? resumeErrorMessage,
    bool clearResumeError = false,
    String? resumeSuccessMessage,
    bool clearResumeSuccess = false,
    bool? isMatchEngineBusy,
    DashboardStats? dashboardStats,
    bool? statsLoading,
    String? statsError,
    bool clearStatsError = false,
    DashboardTab? selectedTab,
    List<JobMatch>? jobMatches,
    bool? recommendationsLoading,
    String? recommendationsError,
    bool clearRecommendationsError = false,
    Set<String>? expandedJobIds,
    Map<String, int>? jobRatings,
    Set<String>? feedbackSubmittedIds,
    String? feedbackSubmittingJobId,
    bool clearFeedbackSubmitting = false,
    String? feedbackError,
    bool clearFeedbackError = false,
    String? transientBanner,
    bool clearTransientBanner = false,
  }) {
    return DashboardState(
      resumePhase: resumePhase ?? this.resumePhase,
      resumeFileName: resumeFileName ?? this.resumeFileName,
      resumeErrorMessage:
          clearResumeError ? null : (resumeErrorMessage ?? this.resumeErrorMessage),
      resumeSuccessMessage: clearResumeSuccess
          ? null
          : (resumeSuccessMessage ?? this.resumeSuccessMessage),
      isMatchEngineBusy: isMatchEngineBusy ?? this.isMatchEngineBusy,
      dashboardStats: dashboardStats ?? this.dashboardStats,
      statsLoading: statsLoading ?? this.statsLoading,
      statsError: clearStatsError ? null : (statsError ?? this.statsError),
      selectedTab: selectedTab ?? this.selectedTab,
      jobMatches: jobMatches ?? this.jobMatches,
      recommendationsLoading:
          recommendationsLoading ?? this.recommendationsLoading,
      recommendationsError: clearRecommendationsError
          ? null
          : (recommendationsError ?? this.recommendationsError),
      expandedJobIds: expandedJobIds ?? this.expandedJobIds,
      jobRatings: jobRatings ?? this.jobRatings,
      feedbackSubmittedIds: feedbackSubmittedIds ?? this.feedbackSubmittedIds,
      feedbackSubmittingJobId: clearFeedbackSubmitting
          ? null
          : (feedbackSubmittingJobId ?? this.feedbackSubmittingJobId),
      feedbackError:
          clearFeedbackError ? null : (feedbackError ?? this.feedbackError),
      transientBanner:
          clearTransientBanner ? null : (transientBanner ?? this.transientBanner),
    );
  }

  @override
  List<Object?> get props => [
        resumePhase,
        resumeFileName,
        resumeErrorMessage,
        resumeSuccessMessage,
        isMatchEngineBusy,
        dashboardStats,
        statsLoading,
        statsError,
        selectedTab,
        jobMatches,
        recommendationsLoading,
        recommendationsError,
        expandedJobIds,
        jobRatings,
        feedbackSubmittedIds,
        feedbackSubmittingJobId,
        feedbackError,
        transientBanner,
      ];
}
