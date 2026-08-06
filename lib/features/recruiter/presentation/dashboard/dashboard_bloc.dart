import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/recruiter_dashboard_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class RecruiterDashboardBloc
    extends Bloc<RecruiterDashboardEvent, RecruiterDashboardState> {
  RecruiterDashboardBloc({required RecruiterDashboardRepository repository})
      : _repository = repository,
        super(const RecruiterDashboardState()) {
    on<RecruiterDashboardStarted>(_onStarted);
    on<RecruiterJobDescriptionChanged>(_onJobDescriptionChanged);
    on<RecruiterUploadJdTapped>(_onUploadJdTapped);
    on<RecruiterTopKChanged>(_onTopKChanged);
    on<RecruiterMaxSalaryChanged>(_onMaxSalaryChanged);
    on<RecruiterMinExperienceChanged>(_onMinExperienceChanged);
    on<RecruiterLocationChanged>(_onLocationChanged);
    on<RecruiterCandidateSelected>(_onCandidateSelected);
    on<RecruiterRunRanking>(_onRunRanking);
    on<RecruiterEnhanceRanking>(_onEnhanceRanking);
  }

  final RecruiterDashboardRepository _repository;

  Future<void> _onStarted(
    RecruiterDashboardStarted event,
    Emitter<RecruiterDashboardState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearErrorMessage: true));

    final result = await _repository.getDashboardData();
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage:
              result.errorMessage ?? 'Unable to load recruiter dashboard',
        ),
      );
      return;
    }

    final data = result.data!;
    emit(
      state.copyWith(
        isLoading: false,
        controls: data.controls,
        stats: data.stats,
        rankings: data.rankedCandidates,
        clearSelectedCandidate: true,
        clearErrorMessage: true,
      ),
    );
  }

  void _onJobDescriptionChanged(
    RecruiterJobDescriptionChanged event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    emit(
      state.copyWith(
        controls: state.controls.copyWith(jobDescriptionText: event.value),
      ),
    );
  }

  void _onUploadJdTapped(
    RecruiterUploadJdTapped event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    emit(
      state.copyWith(
        controls: state.controls.copyWith(
          uploadedJdFileName: 'Senior_SWE_JD.pdf',
        ),
        uploadStatusText: 'PDF uploaded successfully',
      ),
    );
  }

  void _onTopKChanged(
    RecruiterTopKChanged event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    emit(
      state.copyWith(
        controls: state.controls.copyWith(topK: event.value.clamp(1, 100)),
      ),
    );
  }

  void _onMaxSalaryChanged(
    RecruiterMaxSalaryChanged event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    final digits = event.value.replaceAll(RegExp(r'[^0-9]'), '');
    emit(state.copyWith(controls: state.controls.copyWith(maxSalary: digits)));
  }

  void _onMinExperienceChanged(
    RecruiterMinExperienceChanged event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    final digits = event.value.replaceAll(RegExp(r'[^0-9]'), '');
    emit(
      state.copyWith(
        controls: state.controls.copyWith(minExperienceYears: digits),
      ),
    );
  }

  void _onLocationChanged(
    RecruiterLocationChanged event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    emit(state.copyWith(controls: state.controls.copyWith(location: event.value)));
  }

  void _onCandidateSelected(
    RecruiterCandidateSelected event,
    Emitter<RecruiterDashboardState> emit,
  ) {
    if (state.selectedCandidate?.candidateId == event.candidate.candidateId) {
      emit(state.copyWith(clearSelectedCandidate: true));
    } else {
      emit(state.copyWith(selectedCandidate: event.candidate));
    }
  }

  Future<void> _onRunRanking(
    RecruiterRunRanking event,
    Emitter<RecruiterDashboardState> emit,
  ) async {
    emit(state.copyWith(isRunningRanking: true, clearErrorMessage: true));

    final result = await _repository.runRanking(state.controls);
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isRunningRanking: false,
          errorMessage: result.errorMessage ?? 'Unable to run ranking',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isRunningRanking: false,
        rankings: result.data!,
        clearSelectedCandidate: true,
        clearErrorMessage: true,
        clearEnhanceStatusText: true,
      ),
    );
  }

  Future<void> _onEnhanceRanking(
    RecruiterEnhanceRanking event,
    Emitter<RecruiterDashboardState> emit,
  ) async {
    emit(
      state.copyWith(
        isEnhancingRanking: true,
        clearErrorMessage: true,
        clearEnhanceStatusText: true,
      ),
    );

    final result = await _repository.enhanceRanking(
      controls: state.controls,
      currentRankings: state.rankings,
      currentStats: state.stats,
    );

    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isEnhancingRanking: false,
          errorMessage: result.errorMessage ?? 'Unable to enhance ranking',
        ),
      );
      return;
    }

    final data = result.data!;
    emit(
      state.copyWith(
        isEnhancingRanking: false,
        rankings: data.rankings,
        stats: data.stats,
        enhanceStatusText: data.message,
        clearSelectedCandidate: true,
        clearErrorMessage: true,
      ),
    );
  }
}
