import 'data/fake_dashboard_repository.dart';
import 'data/fake_preferences_repository.dart';
import 'domain/repositories/dashboard_repository.dart';
import 'domain/repositories/preferences_repository.dart';
import 'domain/usecases/get_job_seeker_preferences_use_case.dart';
import 'domain/usecases/update_job_seeker_preferences_use_case.dart';
import 'presentation/dashboard/dashboard_bloc.dart';
import 'presentation/dashboard/dashboard_event.dart';
import 'presentation/preferences/preferences_bloc.dart';
import 'presentation/preferences/preferences_event.dart';

class JobSeekerDependencies {
  JobSeekerDependencies._();

  static final DashboardRepository dashboardRepository =
      FakeDashboardRepository();
  static final PreferencesRepository preferencesRepository =
      FakePreferencesRepository();

  static DashboardBloc createDashboardBloc() {
    return DashboardBloc(repository: dashboardRepository)
      ..add(const DashboardStarted());
  }

  static PreferencesBloc createPreferencesBloc() {
    return PreferencesBloc(
      getPreferences: GetJobSeekerPreferencesUseCase(preferencesRepository),
      updatePreferences:
          UpdateJobSeekerPreferencesUseCase(preferencesRepository),
    )..add(const PreferencesStarted());
  }
}
