import '../../../../core/result/operation_result.dart';
import '../models/dashboard_models.dart';

abstract class DashboardRepository {
  Future<OperationResult<ResumeUploadResponse>> uploadResume();

  Future<OperationResult<List<JobMatch>>> getRecommendations();

  Future<OperationResult<void>> submitFeedback(FeedbackRequest request);

  Future<OperationResult<DashboardStats>> getDashboardStats();
}
