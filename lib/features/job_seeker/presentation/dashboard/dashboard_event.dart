import 'package:equatable/equatable.dart';

enum DashboardTab { jobMatches, rankingComparison, aiResumeInsights }

enum ResumeUploadPhase { idle, loading, success, error }

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class DashboardStarted extends DashboardEvent {
  const DashboardStarted();
}

class DashboardResumeReplaceTapped extends DashboardEvent {
  const DashboardResumeReplaceTapped();
}

class DashboardFindPerfectJobs extends DashboardEvent {
  const DashboardFindPerfectJobs();
}

class DashboardEnhanceWithAi extends DashboardEvent {
  const DashboardEnhanceWithAi();
}

class DashboardTabSelected extends DashboardEvent {
  const DashboardTabSelected(this.tab);

  final DashboardTab tab;

  @override
  List<Object?> get props => [tab];
}

class DashboardJobExpandToggled extends DashboardEvent {
  const DashboardJobExpandToggled(this.jobId);

  final String jobId;

  @override
  List<Object?> get props => [jobId];
}

class DashboardJobRatingChanged extends DashboardEvent {
  const DashboardJobRatingChanged(this.jobId, this.rating);

  final String jobId;
  final int rating;

  @override
  List<Object?> get props => [jobId, rating];
}

class DashboardSubmitFeedback extends DashboardEvent {
  const DashboardSubmitFeedback(this.jobId);

  final String jobId;

  @override
  List<Object?> get props => [jobId];
}

class DashboardBannerDismissed extends DashboardEvent {
  const DashboardBannerDismissed();
}
