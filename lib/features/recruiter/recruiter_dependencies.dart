import 'data/fake_recruiter_dashboard_repository.dart';
import 'domain/repositories/recruiter_dashboard_repository.dart';
import 'presentation/dashboard/dashboard_bloc.dart';
import 'presentation/dashboard/dashboard_event.dart';

class RecruiterDependencies {
  RecruiterDependencies._();

  static final RecruiterDashboardRepository dashboardRepository =
      FakeRecruiterDashboardRepository();

  static RecruiterDashboardBloc createDashboardBloc() {
    return RecruiterDashboardBloc(repository: dashboardRepository)
      ..add(const RecruiterDashboardStarted());
  }
}
