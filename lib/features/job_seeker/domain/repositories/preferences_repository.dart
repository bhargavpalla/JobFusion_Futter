import '../../../../core/result/operation_result.dart';
import '../models/job_seeker_preferences.dart';

abstract class PreferencesRepository {
  Future<OperationResult<JobSeekerPreferences>> getJobSeekerPreferences();

  Future<OperationResult<void>> updatePreferences(
    UpdatePreferencesRequest request,
  );
}
