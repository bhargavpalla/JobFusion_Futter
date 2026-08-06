import '../../../core/result/operation_result.dart';
import '../domain/models/dashboard_models.dart';
import '../domain/repositories/dashboard_repository.dart';
import 'dummy/dashboard_dummy_data.dart';

class FakeDashboardRepository implements DashboardRepository {
  @override
  Future<OperationResult<ResumeUploadResponse>> uploadResume() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    return const OperationResult.success(
      ResumeUploadResponse(
        fileName: 'bhargav_4yrs.pdf',
        parsedSuccessfully: true,
      ),
    );
  }

  @override
  Future<OperationResult<List<JobMatch>>> getRecommendations() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return const OperationResult.success(DashboardDummyData.jobMatches);
  }

  @override
  Future<OperationResult<void>> submitFeedback(FeedbackRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (request.rating < 1) {
      return const OperationResult.failure('Rating must be at least 1');
    }
    return const OperationResult.success(null);
  }

  @override
  Future<OperationResult<DashboardStats>> getDashboardStats() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final jobs = DashboardDummyData.jobMatches;
    final top = jobs.map((j) => j.matchPercent).reduce((a, b) => a > b ? a : b);
    return OperationResult.success(
      DashboardStats(
        topMatchPercent: top,
        rankedJobCount: jobs.length,
        resumeAtsScore: 83,
        salaryFitLabel: 'High',
      ),
    );
  }
}
