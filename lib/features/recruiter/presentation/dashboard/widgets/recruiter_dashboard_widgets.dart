import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/theme/recruiter_theme.dart';
import '../../../domain/models/recruiter_models.dart';
import 'recruiter_formatters.dart';

enum RecruiterDashboardTab { candidateRanking, rankingIntelligence }

class RecruiterJdControlsCard extends StatefulWidget {
  const RecruiterJdControlsCard({
    super.key,
    required this.jobDescriptionText,
    required this.uploadedJdFileName,
    required this.uploadStatusText,
    required this.onJobDescriptionChanged,
    required this.onUploadTapped,
  });

  final String jobDescriptionText;
  final String? uploadedJdFileName;
  final String? uploadStatusText;
  final ValueChanged<String> onJobDescriptionChanged;
  final VoidCallback onUploadTapped;

  @override
  State<RecruiterJdControlsCard> createState() => _RecruiterJdControlsCardState();
}

class _RecruiterJdControlsCardState extends State<RecruiterJdControlsCard> {
  late final TextEditingController _jdController;

  @override
  void initState() {
    super.initState();
    _jdController = TextEditingController(text: widget.jobDescriptionText);
  }

  @override
  void didUpdateWidget(covariant RecruiterJdControlsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.jobDescriptionText != widget.jobDescriptionText &&
        _jdController.text != widget.jobDescriptionText) {
      _jdController.text = widget.jobDescriptionText;
    }
  }

  @override
  void dispose() {
    _jdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: RecruiterTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Paste Job Description',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _jdController,
            onChanged: widget.onJobDescriptionChanged,
            maxLines: 6,
            decoration: InputDecoration(
              hintText: 'Paste the JD here....',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFFDDE4EE)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFFDDE4EE)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFFD5DEE9)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Or upload JD (PDF)',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Material(
            color: RecruiterTheme.uploadBg,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              onTap: widget.onUploadTapped,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: RecruiterTheme.uploadBorder),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.upload_file_outlined,
                        color: RecruiterTheme.uploadText, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.uploadedJdFileName ?? 'Choose PDF file',
                        style: const TextStyle(
                          color: RecruiterTheme.uploadText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (widget.uploadStatusText != null) ...[
            const SizedBox(height: 8),
            Text(
              widget.uploadStatusText!,
              style: const TextStyle(
                color: Color(0xFF1A7F37),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class RecruiterSmartFiltersRow extends StatelessWidget {
  const RecruiterSmartFiltersRow({
    super.key,
    required this.controls,
    required this.onTopKChanged,
    required this.onMaxSalaryChanged,
    required this.onMinExperienceChanged,
    required this.onLocationChanged,
  });

  final RecruiterControls controls;
  final ValueChanged<int> onTopKChanged;
  final ValueChanged<String> onMaxSalaryChanged;
  final ValueChanged<String> onMinExperienceChanged;
  final ValueChanged<String> onLocationChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterField(
            title: 'Top K Candidates',
            value: controls.topK.toString(),
            width: 140,
            icon: Icons.tune_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (v) =>
                onTopKChanged(int.tryParse(v)?.clamp(1, 100) ?? 1),
          ),
          const SizedBox(width: 10),
          _FilterField(
            title: 'Max Salary',
            value: controls.maxSalary,
            width: 150,
            icon: Icons.currency_rupee,
            keyboardType: TextInputType.number,
            prefixText: '₹ ',
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: onMaxSalaryChanged,
          ),
          const SizedBox(width: 10),
          _FilterField(
            title: 'Min Exp',
            value: controls.minExperienceYears,
            width: 130,
            icon: Icons.business_center_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: onMinExperienceChanged,
          ),
          const SizedBox(width: 10),
          _FilterField(
            title: 'Location',
            value: controls.location,
            width: 170,
            icon: Icons.location_on_outlined,
            onChanged: onLocationChanged,
          ),
        ],
      ),
    );
  }
}

class _FilterField extends StatefulWidget {
  const _FilterField({
    required this.title,
    required this.value,
    required this.width,
    required this.icon,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.prefixText,
  });

  final String title;
  final String value;
  final double width;
  final IconData icon;
  final ValueChanged<String> onChanged;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? prefixText;

  @override
  State<_FilterField> createState() => _FilterFieldState();
}

class _FilterFieldState extends State<_FilterField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant _FilterField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && _controller.text != widget.value) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDE4EE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              color: RecruiterTheme.muted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          TextField(
            controller: _controller,
            onChanged: widget.onChanged,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.inputFormatters,
            style: const TextStyle(fontSize: 14),
            decoration: InputDecoration(
              isDense: true,
              prefixIcon:
                  Icon(widget.icon, size: 20, color: RecruiterTheme.muted),
              prefixText: widget.prefixText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFDDE4EE)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFDDE4EE)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RecruiterStatsRow extends StatelessWidget {
  const RecruiterStatsRow({super.key, required this.stats});

  final RecruiterDashboardStats stats;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _StatCard(
            title: 'Candidates Screened',
            value: '${stats.candidatesScreened}',
            icon: Icons.groups_outlined,
            iconBg: const Color(0xFFEFF4FF),
          ),
          const SizedBox(width: 10),
          _StatCard(
            title: 'Top Matches',
            value: '${stats.topMatches}',
            icon: Icons.star_outline,
            iconBg: const Color(0xFFECFDF3),
          ),
          const SizedBox(width: 10),
          _StatCard(
            title: 'Avg Match Score',
            value: '${stats.avgMatchScorePercent}%',
            icon: Icons.query_stats_outlined,
            iconBg: const Color(0xFFEFF4FF),
          ),
          const SizedBox(width: 10),
          _StatCard(
            title: 'Hiring Confidence',
            value: '${stats.hiringConfidencePercent}%',
            icon: Icons.shield_outlined,
            iconBg: const Color(0xFFFFFBEA),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconBg,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color iconBg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: RecruiterTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: RecruiterTheme.pillBlue, size: 22),
          ),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(color: RecruiterTheme.muted, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: RecruiterTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class RecruiterRankingPanel extends StatelessWidget {
  const RecruiterRankingPanel({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
    required this.isRankingBusy,
    required this.isRunningRanking,
    required this.isEnhancingRanking,
    required this.isLoading,
    required this.rankings,
    required this.selectedCandidateId,
    required this.onRunRanking,
    required this.onEnhanceRanking,
    required this.onCandidateTap,
  });

  final RecruiterDashboardTab selectedTab;
  final ValueChanged<RecruiterDashboardTab> onTabChanged;
  final bool isRankingBusy;
  final bool isRunningRanking;
  final bool isEnhancingRanking;
  final bool isLoading;
  final List<CandidateRankingItem> rankings;
  final int? selectedCandidateId;
  final VoidCallback onRunRanking;
  final VoidCallback onEnhanceRanking;
  final ValueChanged<CandidateRankingItem> onCandidateTap;

  static final _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: RecruiterTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Candidate Ranking',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                _RankingActionButtons(
                  isRankingBusy: isRankingBusy,
                  isRunningRanking: isRunningRanking,
                  isEnhancingRanking: isEnhancingRanking,
                  onRunRanking: onRunRanking,
                  onEnhanceRanking: onEnhanceRanking,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: RecruiterTheme.divider),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                _TabPill(
                  label: 'Candidate Ranking',
                  selected:
                      selectedTab == RecruiterDashboardTab.candidateRanking,
                  onTap: () =>
                      onTabChanged(RecruiterDashboardTab.candidateRanking),
                ),
                const SizedBox(width: 8),
                _TabPill(
                  label: 'Ranking Intelligence',
                  selected:
                      selectedTab == RecruiterDashboardTab.rankingIntelligence,
                  onTap: () =>
                      onTabChanged(RecruiterDashboardTab.rankingIntelligence),
                ),
              ],
            ),
          ),
          if (selectedTab == RecruiterDashboardTab.candidateRanking) ...[
            const _RankingTableHeader(),
            if (isLoading)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              ...rankings.map(
                (c) => RecruiterCandidateRow(
                  item: c,
                  isExpanded: selectedCandidateId == c.candidateId,
                  onTap: () => onCandidateTap(c),
                ),
              ),
          ] else
            RecruiterRankingIntelligenceSection(rankings: rankings),
        ],
      ),
    );
  }
}

class _RankingActionButtons extends StatelessWidget {
  const _RankingActionButtons({
    required this.isRankingBusy,
    required this.isRunningRanking,
    required this.isEnhancingRanking,
    required this.onRunRanking,
    required this.onEnhanceRanking,
  });

  final bool isRankingBusy;
  final bool isRunningRanking;
  final bool isEnhancingRanking;
  final VoidCallback onRunRanking;
  final VoidCallback onEnhanceRanking;

  @override
  Widget build(BuildContext context) {
    Widget submitButton({required bool fullWidth}) {
      return SizedBox(
        width: fullWidth ? double.infinity : null,
        child: FilledButton(
          onPressed: isRankingBusy ? null : onRunRanking,
          style: FilledButton.styleFrom(
            backgroundColor: RecruiterTheme.navy,
            disabledBackgroundColor: RecruiterTheme.navy.withValues(alpha: 0.6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            shape: RecruiterRankingPanel._buttonShape,
          ),
          child: isRunningRanking
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Submit & Re-rank'),
        ),
      );
    }

    Widget enhanceButton({required bool fullWidth}) {
      return SizedBox(
        width: fullWidth ? double.infinity : null,
        child: OutlinedButton(
          onPressed: isRankingBusy ? null : onEnhanceRanking,
          style: OutlinedButton.styleFrom(
            foregroundColor: RecruiterTheme.navy,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            side: const BorderSide(color: RecruiterTheme.cardBorder),
            shape: RecruiterRankingPanel._buttonShape,
          ),
          child: isEnhancingRanking
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: RecruiterTheme.navy,
                  ),
                )
              : const Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.auto_awesome_outlined,
                      size: 20,
                      color: RecruiterTheme.navy,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Enhance ranking',
                      style: TextStyle(color: RecruiterTheme.navy),
                    ),
                  ],
                ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final stackVertically = constraints.maxWidth < 520;
        if (stackVertically) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              submitButton(fullWidth: true),
              const SizedBox(height: 12),
              enhanceButton(fullWidth: true),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: submitButton(fullWidth: false)),
            const SizedBox(width: 12),
            Expanded(child: enhanceButton(fullWidth: false)),
          ],
        );
      },
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected ? RecruiterTheme.pillBlue : RecruiterTheme.muted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 96,
            height: 2,
            color: selected ? RecruiterTheme.pillBlue : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

class _RankingTableHeader extends StatelessWidget {
  const _RankingTableHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: const [
              Expanded(
                flex: 15,
                child: Text(
                  'CANDIDATE',
                  style: TextStyle(
                    color: RecruiterTheme.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                flex: 8,
                child: Text(
                  'MATCH %',
                  style: TextStyle(
                    color: RecruiterTheme.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                flex: 12,
                child: Text(
                  'SALARY',
                  style: TextStyle(
                    color: RecruiterTheme.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                flex: 10,
                child: Text(
                  'SKILLS',
                  style: TextStyle(
                    color: RecruiterTheme.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: RecruiterTheme.divider),
      ],
    );
  }
}

class RecruiterCandidateRow extends StatelessWidget {
  const RecruiterCandidateRow({
    super.key,
    required this.item,
    required this.isExpanded,
    required this.onTap,
  });

  final CandidateRankingItem item;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: isExpanded ? RecruiterTheme.rowExpandedBg : Colors.white,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 15,
                        child: Text(
                          recruiterFirstNameOnly(item.candidateName),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 8,
                        child: _MatchPill('${(item.score * 100).round()}%'),
                      ),
                      Expanded(
                        flex: 12,
                        child: Text(
                          '₹${formatRecruiterMoney(item.currentSalary)}',
                          style: const TextStyle(
                            color: RecruiterTheme.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 10,
                        child: Text(
                          '${item.skillsMatchPercent}%',
                          style: const TextStyle(
                            color: RecruiterTheme.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (isExpanded) ...[
                    const SizedBox(height: 10),
                    _CandidateDetailPanel(candidate: item),
                  ],
                ],
              ),
            ),
          ),
        ),
        const Divider(height: 1, color: RecruiterTheme.divider),
      ],
    );
  }
}

class _MatchPill extends StatelessWidget {
  const _MatchPill(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: RecruiterTheme.matchPillBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: RecruiterTheme.matchPillBorder),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: RecruiterTheme.matchPillText,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _CandidateDetailPanel extends StatelessWidget {
  const _CandidateDetailPanel({required this.candidate});

  final CandidateRankingItem candidate;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: RecruiterTheme.detailPanelBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RecruiterTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            candidate.candidateName,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(candidate.role,
              style: const TextStyle(color: RecruiterTheme.muted, fontSize: 13)),
          const SizedBox(height: 4),
          Text(
            '₹${formatRecruiterMoney(candidate.currentSalary)} · ${candidate.location}',
            style: const TextStyle(color: RecruiterTheme.muted, fontSize: 13),
          ),
          const SizedBox(height: 10),
          const Text(
            'Resume summary',
            style: TextStyle(
              color: RecruiterTheme.muted,
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            candidate.resumeSummary,
            style: const TextStyle(
              color: RecruiterTheme.textSecondary,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ContactChip(candidate.email),
              _ContactChip(candidate.phone),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactChip extends StatelessWidget {
  const _ContactChip(this.value);

  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F4F7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE4E7EC)),
      ),
      child: Text(value, style: const TextStyle(fontSize: 12)),
    );
  }
}

class RecruiterRankingIntelligenceSection extends StatelessWidget {
  const RecruiterRankingIntelligenceSection({super.key, required this.rankings});

  final List<CandidateRankingItem> rankings;

  @override
  Widget build(BuildContext context) {
    final top = rankings.take(4).toList();
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _MetricScrollRow(
            children: const [
              _IntelligenceMetricCard(
                title: 'NDCG BEFORE',
                value: '0.0000',
                bg: Color(0xFFEFF4FF),
                icon: Icons.query_stats_outlined,
              ),
              _IntelligenceMetricCard(
                title: 'NDCG AFTER',
                value: '0.0000',
                bg: Color(0xFFEFF4FF),
                icon: Icons.query_stats_outlined,
              ),
              _IntelligenceMetricCard(
                title: 'LIFT (NDCG)',
                value: '0.0000',
                bg: Color(0xFFECFDF3),
                icon: Icons.psychology_outlined,
              ),
              _IntelligenceMetricCard(
                title: 'AI CONFIDENCE',
                value: '96%',
                bg: Color(0xFFFFFBEA),
                icon: Icons.shield_outlined,
              ),
            ],
          ),
          const SizedBox(height: 10),
          _MetricScrollRow(
            children: const [
              _IntelligenceMetricCard(
                title: 'SPEARMAN RANK',
                value: '1.0000',
                bg: Color(0xFFEFF4FF),
                icon: Icons.query_stats_outlined,
              ),
              _IntelligenceMetricCard(
                title: 'REORDERED',
                value: '0%',
                bg: Color(0xFFEFF4FF),
                icon: Icons.swap_vert,
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _IntelligenceListCard(
                  title: 'Before Feedback',
                  subtitle: 'BASELINE',
                  scorePrefix: 'score',
                  items: top,
                ),
                const SizedBox(width: 10),
                _IntelligenceListCard(
                  title: 'After Feedback',
                  subtitle: '',
                  scorePrefix: 'adj',
                  items: top,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricScrollRow extends StatelessWidget {
  const _MetricScrollRow({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(width: 10),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _IntelligenceMetricCard extends StatelessWidget {
  const _IntelligenceMetricCard({
    required this.title,
    required this.value,
    required this.bg,
    required this.icon,
  });

  final String title;
  final String value;
  final Color bg;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RecruiterTheme.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: RecruiterTheme.pillBlue, size: 20),
          ),
          const SizedBox(height: 6),
          Text(title,
              style: const TextStyle(
                color: RecruiterTheme.muted,
                fontSize: 11,
              )),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: RecruiterTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _IntelligenceListCard extends StatelessWidget {
  const _IntelligenceListCard({
    required this.title,
    required this.subtitle,
    required this.scorePrefix,
    required this.items,
  });

  final String title;
  final String subtitle;
  final String scorePrefix;
  final List<CandidateRankingItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RecruiterTheme.cardBorder),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: const BoxDecoration(
              color: RecruiterTheme.intelligenceHeader,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF98A2B3),
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: RecruiterTheme.navy,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.candidateName,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '$scorePrefix: ${item.score.toStringAsFixed(3)}',
                              style: const TextStyle(
                                color: RecruiterTheme.muted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (index != items.length - 1)
                  const Divider(height: 1, color: RecruiterTheme.divider),
              ],
            );
          }),
        ],
      ),
    );
  }
}
