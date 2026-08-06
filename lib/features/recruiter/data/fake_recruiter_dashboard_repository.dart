import '../../../core/result/operation_result.dart';
import '../domain/models/recruiter_models.dart';
import '../domain/repositories/recruiter_dashboard_repository.dart';
import 'dummy/recruiter_dashboard_dummy_data.dart';

class FakeRecruiterDashboardRepository implements RecruiterDashboardRepository {
  @override
  Future<OperationResult<RecruiterDashboardData>> getDashboardData() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return const OperationResult.success(RecruiterDashboardDummyData.dashboardData);
  }

  @override
  Future<OperationResult<List<CandidateRankingItem>>> runRanking(
    RecruiterControls controls,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 650));

    final maxSalary = int.tryParse(controls.maxSalary) ?? 0x7fffffff;
    final minExp = int.tryParse(controls.minExperienceYears) ?? 0;
    final normalizedLocation = controls.location.trim().toLowerCase();

    final filtered = RecruiterDashboardDummyData.candidates
        .where(
          (c) =>
              c.currentSalary <= maxSalary &&
              c.yearsExperience >= minExp &&
              (normalizedLocation.isEmpty ||
                  c.location.toLowerCase().contains(normalizedLocation)),
        )
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    final topK = controls.topK.clamp(1, 100);
    final ranked = filtered
        .take(topK)
        .toList()
        .asMap()
        .entries
        .map((e) => e.value.copyWith(rank: e.key + 1))
        .toList();

    return OperationResult.success(ranked);
  }

  @override
  Future<OperationResult<RecruiterEnhanceResult>> enhanceRanking({
    required RecruiterControls controls,
    required List<CandidateRankingItem> currentRankings,
    required RecruiterDashboardStats currentStats,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    final source = currentRankings.isNotEmpty
        ? currentRankings
        : RecruiterDashboardDummyData.candidates;

    final enhanced = source
        .map(
          (c) => c.copyWith(
            skillsMatchPercent: (c.skillsMatchPercent + 3).clamp(0, 99),
            score: (c.score + 0.02).clamp(0.0, 0.99),
          ),
        )
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    final ranked = enhanced
        .asMap()
        .entries
        .map((e) => e.value.copyWith(rank: e.key + 1))
        .toList();

    final stats = RecruiterDashboardStats(
      candidatesScreened: currentStats.candidatesScreened,
      topMatches: currentStats.topMatches,
      avgMatchScorePercent:
          (currentStats.avgMatchScorePercent + 4).clamp(0, 99),
      hiringConfidencePercent:
          (currentStats.hiringConfidencePercent + 2).clamp(0, 99),
    );

    return OperationResult.success(
      RecruiterEnhanceResult(
        rankings: ranked,
        stats: stats,
        message:
            'Ranking enhanced with AI feedback — candidate order and match scores updated.',
      ),
    );
  }
}
