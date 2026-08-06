import 'package:flutter/material.dart';

import '../../../../../core/theme/dashboard_theme.dart';
import '../../../data/dummy/ai_resume_insights_dummy_data.dart';
import '../../../data/dummy/dashboard_dummy_data.dart';
import '../../../domain/models/dashboard_models.dart';
import '../dashboard_event.dart';

class DashboardStepHeader extends StatelessWidget {
  const DashboardStepHeader({
    super.key,
    required this.stepNumber,
    required this.title,
  });

  final int stepNumber;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: DashboardTheme.navy,
          child: Text(
            '$stepNumber',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}

class UploadCard extends StatelessWidget {
  const UploadCard({
    super.key,
    required this.phase,
    required this.fileName,
    this.successMessage,
    this.errorMessage,
    required this.onReplace,
  });

  final ResumeUploadPhase phase;
  final String fileName;
  final String? successMessage;
  final String? errorMessage;
  final VoidCallback onReplace;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: phase == ResumeUploadPhase.loading ? null : onReplace,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        decoration: BoxDecoration(
          color: DashboardTheme.surfaceBlue,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: DashboardTheme.navy, width: 2),
        ),
        child: Column(
          children: [
            if (phase == ResumeUploadPhase.loading) ...[
              const CircularProgressIndicator(color: DashboardTheme.navy),
              const SizedBox(height: 12),
              Text('Uploading…', style: TextStyle(color: DashboardTheme.muted)),
            ] else ...[
              Icon(Icons.upload_outlined, size: 40, color: DashboardTheme.navy),
              const SizedBox(height: 12),
              Text(
                fileName.isEmpty ? 'No file selected' : fileName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'Click or drop to replace',
                style: TextStyle(color: DashboardTheme.muted, fontSize: 13),
              ),
            ],
            if (phase == ResumeUploadPhase.success && successMessage != null) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle_outline,
                      color: DashboardTheme.success, size: 20),
                  const SizedBox(width: 8),
                  Text(successMessage!,
                      style: const TextStyle(color: DashboardTheme.success)),
                ],
              ),
            ],
            if (phase == ResumeUploadPhase.error && errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(errorMessage!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            if (phase == ResumeUploadPhase.idle) ...[
              const SizedBox(height: 8),
              Text('PDF or DOCX, up to 10 MB',
                  style: TextStyle(color: DashboardTheme.muted, fontSize: 12)),
            ],
          ],
        ),
      ),
    );
  }
}

class RecommendationsStatsCard extends StatelessWidget {
  const RecommendationsStatsCard({
    super.key,
    required this.stats,
    required this.loading,
    this.error,
  });

  final DashboardStats? stats;
  final bool loading;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: DashboardTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enhanced Recommendations Dashboard',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            height: 1.25,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Your personalized ranking, powered by feedback-aware AI',
                      style: const TextStyle(
                        color: DashboardTheme.muted,
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: DashboardTheme.statTopMatchBg,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt, size: 16, color: DashboardTheme.navy),
                    SizedBox(width: 4),
                    Text('Live',
                        style: TextStyle(
                          color: DashboardTheme.navy,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        )),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (loading)
            const LinearProgressIndicator(color: DashboardTheme.navy)
          else if (error != null)
            Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error))
          else if (stats != null)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _StatTile(
                    label: 'TOP MATCH',
                    value: '${stats!.topMatchPercent}%',
                    sub: 'Match Score',
                    bg: DashboardTheme.statTopMatchBg,
                    icon: Icons.track_changes_outlined,
                  ),
                  _StatTile(
                    label: 'RANKED',
                    value: '${stats!.rankedJobCount}',
                    sub: 'Jobs Found',
                    bg: DashboardTheme.statRankedBg,
                    icon: Icons.layers_outlined,
                  ),
                  _StatTile(
                    label: 'ESTIMATE',
                    value: '${stats!.resumeAtsScore}',
                    sub: 'Resume ATS Score',
                    bg: DashboardTheme.statEstimateBg,
                    icon: Icons.health_and_safety_outlined,
                  ),
                  _StatTile(
                    label: 'MARKET',
                    value: stats!.salaryFitLabel,
                    sub: 'Salary Fit',
                    bg: DashboardTheme.statMarketBg,
                    icon: Icons.currency_rupee,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.sub,
    required this.bg,
    required this.icon,
  });

  final String label;
  final String value;
  final String sub;
  final Color bg;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: DashboardTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: DashboardTheme.navy),
              ),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    color: DashboardTheme.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: DashboardTheme.navy,
                  height: 1.1,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            sub,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: DashboardTheme.muted,
              fontSize: 12,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class JobMatchCard extends StatelessWidget {
  const JobMatchCard({
    super.key,
    required this.job,
    required this.expanded,
    required this.rating,
    required this.feedbackSubmitted,
    required this.feedbackSubmitting,
    required this.onExpandToggle,
    required this.onRatingChanged,
    required this.onSubmitFeedback,
  });

  final JobMatch job;
  final bool expanded;
  final int rating;
  final bool feedbackSubmitted;
  final bool feedbackSubmitting;
  final VoidCallback onExpandToggle;
  final ValueChanged<int> onRatingChanged;
  final VoidCallback onSubmitFeedback;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: DashboardTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: DashboardTheme.navy,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${job.rank}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(job.title,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: job.tags
                          .map(
                            (tag) => Chip(
                              label: Text(tag, style: const TextStyle(fontSize: 11)),
                              backgroundColor: DashboardTheme.statTopMatchBg,
                              labelStyle:
                                  const TextStyle(color: DashboardTheme.navy),
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${job.matchPercent}%',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: DashboardTheme.navy,
                          )),
                  const Text('MATCH',
                      style: TextStyle(color: DashboardTheme.muted, fontSize: 11)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: job.matchPercent / 100,
              minHeight: 6,
              backgroundColor: DashboardTheme.surfaceBlue,
              color: DashboardTheme.navy,
            ),
          ),
          TextButton(
            onPressed: onExpandToggle,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('View details',
                    style: TextStyle(color: DashboardTheme.navy)),
                Icon(
                  expanded ? Icons.expand_less : Icons.expand_more,
                  color: DashboardTheme.navy,
                ),
              ],
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: job.detailBullets
                  .map((line) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text('• $line',
                            style: TextStyle(color: DashboardTheme.muted)),
                      ))
                  .toList(),
            ),
            crossFadeState: expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 220),
          ),
          const SizedBox(height: 8),
          Text('Rate this match (1–5)',
              style: TextStyle(color: DashboardTheme.muted, fontSize: 12)),
          Row(
            children: List.generate(5, (index) {
              final value = index + 1;
              final selected = rating == value;
              return IconButton(
                onPressed: feedbackSubmitted || feedbackSubmitting
                    ? null
                    : () => onRatingChanged(value),
                icon: Icon(
                  selected ? Icons.star : Icons.star_border,
                  color: DashboardTheme.navy,
                ),
              );
            }),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton(
              onPressed: feedbackSubmitted || feedbackSubmitting
                  ? null
                  : onSubmitFeedback,
              child: Text(
                feedbackSubmitting ? 'Submitting…' : 'Submit feedback',
                style: const TextStyle(color: DashboardTheme.navy),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RankingComparisonSection extends StatelessWidget {
  const RankingComparisonSection({super.key, required this.entries});

  final List<JobRankingEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            style: TextStyle(color: DashboardTheme.muted, fontSize: 13),
            children: const [
              TextSpan(text: 'Click '),
              TextSpan(
                text: 'Enhance with AI Feedback',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: DashboardTheme.navy,
                ),
              ),
              TextSpan(
                  text: ' to see how your ratings re-ranked the matches.'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: DashboardTheme.navy,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.layers_outlined, color: Colors.white, size: 22),
              const SizedBox(width: 10),
              Text(
                'Current Ranking (Top ${entries.length})',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ...entries.map(
          (entry) => Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: DashboardTheme.cardBorder),
            ),
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: DashboardTheme.navy,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${entry.rank}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.jobTitle,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        'score: ${entry.score.toStringAsFixed(3)}',
                        style: TextStyle(
                            color: DashboardTheme.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class AiResumeInsightsSection extends StatelessWidget {
  const AiResumeInsightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final data = AiResumeInsightsDummyData.insights;
    final narrow = MediaQuery.sizeOf(context).width < 520;

    final row1 = [
      _InsightCard(
        title: data.missingSkills.title,
        subtitle: data.missingSkills.subtitle,
        chips: data.missingSkills.skillChips,
        icon: Icons.sell_outlined,
        iconBg: const Color(0xFFFFF8E6),
        iconColor: const Color(0xFFE8A317),
      ),
      _InsightCard(
        title: data.suggestedKeywords.title,
        subtitle: data.suggestedKeywords.subtitle,
        chips: data.suggestedKeywords.keywordChips,
        icon: Icons.auto_awesome_outlined,
        iconBg: const Color(0xFFE3F2FD),
        iconColor: DashboardTheme.navy,
      ),
    ];

    final row2 = [
      _BulletInsightCard(
        title: data.strongSections.title,
        bullets: data.strongSections.bulletPoints,
      ),
      _ScoreInsightCard(insight: data.improvementScore),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'AI Resume Insights',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 10),
        if (narrow) ...[
          row1[0],
          const SizedBox(height: 10),
          row1[1],
          const SizedBox(height: 10),
          row2[0],
          const SizedBox(height: 10),
          row2[1],
        ] else ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: row1[0]),
              const SizedBox(width: 10),
              Expanded(child: row1[1]),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: row2[0]),
              const SizedBox(width: 10),
              Expanded(child: row2[1]),
            ],
          ),
        ],
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.subtitle,
    required this.chips,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final List<String> chips;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return _cardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconHeader(icon, iconBg, iconColor),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(subtitle, style: TextStyle(color: DashboardTheme.muted, fontSize: 12)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: chips
                .map((c) => Chip(
                      label: Text(c, style: const TextStyle(fontSize: 11)),
                      backgroundColor: const Color(0xFFF3F4F6),
                      visualDensity: VisualDensity.compact,
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _BulletInsightCard extends StatelessWidget {
  const _BulletInsightCard({required this.title, required this.bullets});

  final String title;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    return _cardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconHeader(Icons.check_circle_outline,
              const Color(0xFFE6F7EC), DashboardTheme.success),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...bullets.map((b) => Text('• $b',
              style: const TextStyle(
                  color: DashboardTheme.success, fontSize: 13))),
        ],
      ),
    );
  }
}

class _ScoreInsightCard extends StatelessWidget {
  const _ScoreInsightCard({required this.insight});

  final ImprovementScoreInsight insight;

  @override
  Widget build(BuildContext context) {
    return _cardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconHeader(Icons.trending_up,
              DashboardTheme.statTopMatchBg, DashboardTheme.navy),
          Text(insight.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('${insight.score}/${insight.scoreMax}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: DashboardTheme.navy,
                  )),
          LinearProgressIndicator(
            value: insight.score / insight.scoreMax,
            color: DashboardTheme.navy,
            backgroundColor: DashboardTheme.surfaceBlue,
          ),
          const SizedBox(height: 8),
          Text(insight.description,
              style: TextStyle(color: DashboardTheme.muted, fontSize: 12)),
        ],
      ),
    );
  }
}

Widget _cardShell({required Widget child}) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: DashboardTheme.cardBorder),
    ),
    child: child,
  );
}

Widget _iconHeader(IconData icon, Color bg, Color color) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Icon(icon, size: 20, color: color),
    ),
  );
}

/// Static ranking list for the ranking tab.
List<JobRankingEntry> get dashboardRankingEntries =>
    DashboardDummyData.jobRankingEntries;
