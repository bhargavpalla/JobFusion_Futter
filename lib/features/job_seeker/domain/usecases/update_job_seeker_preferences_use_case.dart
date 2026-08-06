import '../../../../core/result/operation_result.dart';
import '../models/job_seeker_preferences.dart';
import '../repositories/preferences_repository.dart';

class UpdateJobSeekerPreferencesUseCase {
  const UpdateJobSeekerPreferencesUseCase(this._repository);

  final PreferencesRepository _repository;

  Future<OperationResult<void>> call(UpdatePreferencesRequest request) {
    return _repository.updatePreferences(request);
  }
}
