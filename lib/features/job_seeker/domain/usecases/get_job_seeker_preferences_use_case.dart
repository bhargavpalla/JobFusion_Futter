import '../../../../core/result/operation_result.dart';
import '../models/job_seeker_preferences.dart';
import '../repositories/preferences_repository.dart';

class GetJobSeekerPreferencesUseCase {
  const GetJobSeekerPreferencesUseCase(this._repository);

  final PreferencesRepository _repository;

  Future<OperationResult<JobSeekerPreferences>> call() {
    return _repository.getJobSeekerPreferences();
  }
}
