import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/job_seeker_preferences.dart';
import '../../domain/usecases/get_job_seeker_preferences_use_case.dart';
import '../../domain/usecases/update_job_seeker_preferences_use_case.dart';
import 'preferences_event.dart';
import 'preferences_state.dart';

class PreferencesBloc extends Bloc<PreferencesEvent, PreferencesState> {
  PreferencesBloc({
    required GetJobSeekerPreferencesUseCase getPreferences,
    required UpdateJobSeekerPreferencesUseCase updatePreferences,
  })  : _getPreferences = getPreferences,
        _updatePreferences = updatePreferences,
        super(const PreferencesState()) {
    on<PreferencesStarted>(_onStarted);
    on<PreferencesLocationChanged>(_onLocationChanged);
    on<PreferencesDesiredSalaryChanged>(_onDesiredSalaryChanged);
    on<PreferencesYearsExperienceChanged>(_onYearsExperienceChanged);
    on<PreferencesLocationWeightChanged>(_onLocationWeightChanged);
    on<PreferencesSalaryWeightChanged>(_onSalaryWeightChanged);
    on<PreferencesExperienceWeightChanged>(_onExperienceWeightChanged);
    on<PreferencesSaveClicked>(_onSaveClicked);
  }

  final GetJobSeekerPreferencesUseCase _getPreferences;
  final UpdateJobSeekerPreferencesUseCase _updatePreferences;

  Future<void> _onStarted(
    PreferencesStarted event,
    Emitter<PreferencesState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));
    final result = await _getPreferences();
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: result.errorMessage ?? 'Could not load preferences',
        ),
      );
      return;
    }

    final prefs = result.data!;
    emit(
      state.copyWith(
        isLoading: false,
        location: prefs.location,
        desiredSalary: prefs.desiredSalary,
        yearsExperience: prefs.yearsExperience,
        locationWeightPercent: prefs.locationWeightPercent,
        salaryWeightPercent: prefs.salaryWeightPercent,
        experienceWeightPercent: prefs.experienceWeightPercent,
        clearError: true,
      ),
    );
  }

  void _onLocationChanged(
    PreferencesLocationChanged event,
    Emitter<PreferencesState> emit,
  ) {
    emit(
      state.copyWith(
        location: event.value,
        clearError: true,
        clearSuccess: true,
      ),
    );
  }

  void _onDesiredSalaryChanged(
    PreferencesDesiredSalaryChanged event,
    Emitter<PreferencesState> emit,
  ) {
    emit(
      state.copyWith(
        desiredSalary: event.value.replaceAll(RegExp(r'[^0-9]'), ''),
        clearError: true,
        clearSuccess: true,
      ),
    );
  }

  void _onYearsExperienceChanged(
    PreferencesYearsExperienceChanged event,
    Emitter<PreferencesState> emit,
  ) {
    emit(
      state.copyWith(
        yearsExperience: event.value.replaceAll(RegExp(r'[^0-9]'), ''),
        clearError: true,
        clearSuccess: true,
      ),
    );
  }

  void _onLocationWeightChanged(
    PreferencesLocationWeightChanged event,
    Emitter<PreferencesState> emit,
  ) {
    emit(
      state.copyWith(
        locationWeightPercent: event.percent.clamp(0, 100),
        clearSuccess: true,
      ),
    );
  }

  void _onSalaryWeightChanged(
    PreferencesSalaryWeightChanged event,
    Emitter<PreferencesState> emit,
  ) {
    emit(
      state.copyWith(
        salaryWeightPercent: event.percent.clamp(0, 100),
        clearSuccess: true,
      ),
    );
  }

  void _onExperienceWeightChanged(
    PreferencesExperienceWeightChanged event,
    Emitter<PreferencesState> emit,
  ) {
    emit(
      state.copyWith(
        experienceWeightPercent: event.percent.clamp(0, 100),
        clearSuccess: true,
      ),
    );
  }

  Future<void> _onSaveClicked(
    PreferencesSaveClicked event,
    Emitter<PreferencesState> emit,
  ) async {
    final request = UpdatePreferencesRequest(
      location: state.location.trim(),
      desiredSalary: state.desiredSalary.trim(),
      yearsExperience: state.yearsExperience.trim(),
      locationWeightPercent: state.locationWeightPercent,
      salaryWeightPercent: state.salaryWeightPercent,
      experienceWeightPercent: state.experienceWeightPercent,
    );

    emit(state.copyWith(isSaving: true, clearError: true, clearSuccess: true));

    final result = await _updatePreferences(request);
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isSaving: false,
          errorMessage: result.errorMessage ?? 'Could not save preferences',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isSaving: false,
        saveSuccessMessage: 'Preferences saved',
      ),
    );
  }
}
