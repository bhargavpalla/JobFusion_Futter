import '../../../../core/result/operation_result.dart';
import '../models/recruiter_models.dart';

abstract class RecruiterDashboardRepository {
  Future<OperationResult<RecruiterDashboardData>> getDashboardData();

  Future<OperationResult<List<CandidateRankingItem>>> runRanking(
    RecruiterControls controls,
  );

  Future<OperationResult<RecruiterEnhanceResult>> enhanceRanking({
    required RecruiterControls controls,
    required List<CandidateRankingItem> currentRankings,
    required RecruiterDashboardStats currentStats,
  });
}
