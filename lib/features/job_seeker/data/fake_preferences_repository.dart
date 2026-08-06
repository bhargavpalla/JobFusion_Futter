import '../../../core/result/operation_result.dart';
import '../domain/models/job_seeker_preferences.dart';
import '../domain/repositories/preferences_repository.dart';

class FakePreferencesRepository implements PreferencesRepository {
  @override
  Future<OperationResult<JobSeekerPreferences>> getJobSeekerPreferences() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return const OperationResult.success(
      JobSeekerPreferences(
        location: 'Bengaluru, India',
        desiredSalary: '2200000',
        yearsExperience: '3',
        locationWeightPercent: 30,
        salaryWeightPercent: 40,
        experienceWeightPercent: 30,
      ),
    );
  }

  @override
  Future<OperationResult<void>> updatePreferences(
    UpdatePreferencesRequest request,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return const OperationResult.success(null);
  }
}
