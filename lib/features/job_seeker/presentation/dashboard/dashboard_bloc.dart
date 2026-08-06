import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/dashboard_models.dart';
import '../../domain/repositories/dashboard_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({required DashboardRepository repository})
      : _repository = repository,
        super(const DashboardState()) {
    on<DashboardStarted>(_onStarted);
    on<DashboardResumeReplaceTapped>(_onResumeReplace);
    on<DashboardFindPerfectJobs>(_onFindPerfectJobs);
    on<DashboardEnhanceWithAi>(_onEnhanceWithAi);
    on<DashboardTabSelected>(_onTabSelected);
    on<DashboardJobExpandToggled>(_onJobExpandToggled);
    on<DashboardJobRatingChanged>(_onJobRatingChanged);
    on<DashboardSubmitFeedback>(_onSubmitFeedback);
    on<DashboardBannerDismissed>(
      (event, emit) => emit(state.copyWith(clearTransientBanner: true)),
    );
  }

  final DashboardRepository _repository;

  Future<void> _onStarted(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    await _loadStats(emit);
    await _loadRecommendations(emit);
  }

  Future<void> _onResumeReplace(
    DashboardResumeReplaceTapped event,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      state.copyWith(
        resumePhase: ResumeUploadPhase.loading,
        clearResumeError: true,
        clearResumeSuccess: true,
      ),
    );

    final result = await _repository.uploadResume();
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          resumePhase: ResumeUploadPhase.error,
          resumeErrorMessage: result.errorMessage ?? 'Upload failed',
          clearResumeSuccess: true,
        ),
      );
      return;
    }

    final upload = result.data!;
    emit(
      state.copyWith(
        resumePhase: upload.parsedSuccessfully
            ? ResumeUploadPhase.success
            : ResumeUploadPhase.error,
        resumeFileName: upload.fileName,
        resumeSuccessMessage:
            upload.parsedSuccessfully ? 'Resume parsed successfully' : null,
        resumeErrorMessage: upload.parsedSuccessfully
            ? null
            : (upload.message ?? 'Could not parse resume'),
      ),
    );
  }

  Future<void> _onFindPerfectJobs(
    DashboardFindPerfectJobs event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(isMatchEngineBusy: true, clearTransientBanner: true));

    final statsResult = await _repository.getDashboardStats();
    if (statsResult.isSuccess) {
      emit(state.copyWith(dashboardStats: statsResult.data));
    }

    final recResult = await _repository.getRecommendations();
    if (!recResult.isSuccess) {
      emit(
        state.copyWith(
          isMatchEngineBusy: false,
          transientBanner: recResult.errorMessage ?? 'Match run failed',
        ),
      );
      return;
    }

    emit(
      _withJobs(recResult.data!).copyWith(
        isMatchEngineBusy: false,
        transientBanner: 'Job list refreshed with latest matches.',
      ),
    );
  }

  Future<void> _onEnhanceWithAi(
    DashboardEnhanceWithAi event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(isMatchEngineBusy: true));
    await Future<void>.delayed(const Duration(milliseconds: 500));
    emit(
      state.copyWith(
        isMatchEngineBusy: false,
        transientBanner:
            'AI feedback queued — recommendations will update shortly.',
      ),
    );
  }

  void _onTabSelected(DashboardTabSelected event, Emitter<DashboardState> emit) {
    emit(state.copyWith(selectedTab: event.tab));
  }

  void _onJobExpandToggled(
    DashboardJobExpandToggled event,
    Emitter<DashboardState> emit,
  ) {
    final next = Set<String>.from(state.expandedJobIds);
    if (!next.add(event.jobId)) next.remove(event.jobId);
    emit(state.copyWith(expandedJobIds: next));
  }

  void _onJobRatingChanged(
    DashboardJobRatingChanged event,
    Emitter<DashboardState> emit,
  ) {
    final ratings = Map<String, int>.from(state.jobRatings);
    ratings[event.jobId] = event.rating.clamp(1, 5);
    emit(state.copyWith(jobRatings: ratings, clearFeedbackError: true));
  }

  Future<void> _onSubmitFeedback(
    DashboardSubmitFeedback event,
    Emitter<DashboardState> emit,
  ) async {
    final rating = state.jobRatings[event.jobId];
    if (rating == null) return;

    emit(
      state.copyWith(
        feedbackSubmittingJobId: event.jobId,
        clearFeedbackError: true,
      ),
    );

    final result = await _repository.submitFeedback(
      FeedbackRequest(jobMatchId: event.jobId, rating: rating.toDouble()),
    );

    if (!result.isSuccess) {
      emit(
        state.copyWith(
          clearFeedbackSubmitting: true,
          feedbackError: result.errorMessage ?? 'Could not submit feedback',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        clearFeedbackSubmitting: true,
        feedbackSubmittedIds: {...state.feedbackSubmittedIds, event.jobId},
      ),
    );
  }

  Future<void> _loadStats(Emitter<DashboardState> emit) async {
    emit(state.copyWith(statsLoading: true, clearStatsError: true));
    final result = await _repository.getDashboardStats();
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          statsLoading: false,
          statsError: result.errorMessage ?? 'Could not load stats',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        dashboardStats: result.data,
        statsLoading: false,
        clearStatsError: true,
      ),
    );
  }

  Future<void> _loadRecommendations(Emitter<DashboardState> emit) async {
    emit(state.copyWith(recommendationsLoading: true, clearRecommendationsError: true));
    final result = await _repository.getRecommendations();
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          recommendationsLoading: false,
          recommendationsError:
              result.errorMessage ?? 'Could not load jobs',
        ),
      );
      return;
    }
    emit(
      _withJobs(result.data!).copyWith(
        recommendationsLoading: false,
        clearRecommendationsError: true,
      ),
    );
  }

  DashboardState _withJobs(List<JobMatch> jobs) {
    final ratings = <String, int>{};
    for (final job in jobs) {
      ratings[job.id] =
          state.jobRatings[job.id] ?? _defaultRatingForRank(job.rank);
    }
    return state.copyWith(jobMatches: jobs, jobRatings: ratings);
  }

  int _defaultRatingForRank(int rank) => rank == 1 ? 3 : 4;
}
