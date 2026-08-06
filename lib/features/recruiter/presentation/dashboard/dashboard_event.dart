import 'package:equatable/equatable.dart';

import '../../domain/models/recruiter_models.dart';

abstract class RecruiterDashboardEvent extends Equatable {
  const RecruiterDashboardEvent();

  @override
  List<Object?> get props => [];
}

class RecruiterDashboardStarted extends RecruiterDashboardEvent {
  const RecruiterDashboardStarted();
}

class RecruiterJobDescriptionChanged extends RecruiterDashboardEvent {
  const RecruiterJobDescriptionChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class RecruiterUploadJdTapped extends RecruiterDashboardEvent {
  const RecruiterUploadJdTapped();
}

class RecruiterTopKChanged extends RecruiterDashboardEvent {
  const RecruiterTopKChanged(this.value);

  final int value;

  @override
  List<Object?> get props => [value];
}

class RecruiterMaxSalaryChanged extends RecruiterDashboardEvent {
  const RecruiterMaxSalaryChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class RecruiterMinExperienceChanged extends RecruiterDashboardEvent {
  const RecruiterMinExperienceChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class RecruiterLocationChanged extends RecruiterDashboardEvent {
  const RecruiterLocationChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class RecruiterCandidateSelected extends RecruiterDashboardEvent {
  const RecruiterCandidateSelected(this.candidate);

  final CandidateRankingItem candidate;

  @override
  List<Object?> get props => [candidate];
}

class RecruiterRunRanking extends RecruiterDashboardEvent {
  const RecruiterRunRanking();
}

class RecruiterEnhanceRanking extends RecruiterDashboardEvent {
  const RecruiterEnhanceRanking();
}
