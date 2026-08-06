import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/dashboard_theme.dart';
import 'dashboard_bloc.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';
import 'widgets/dashboard_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            if (state.transientBanner != null) ...[
              _Banner(
                message: state.transientBanner!,
                onDismiss: () =>
                    context.read<DashboardBloc>().add(const DashboardBannerDismissed()),
              ),
              const SizedBox(height: 20),
            ],
            const DashboardStepHeader(
              stepNumber: 1,
              title: 'Upload your resume',
            ),
            const SizedBox(height: 10),
            UploadCard(
              phase: state.resumePhase,
              fileName: state.resumeFileName,
              successMessage: state.resumeSuccessMessage,
              errorMessage: state.resumeErrorMessage,
              onReplace: () => context
                  .read<DashboardBloc>()
                  .add(const DashboardResumeReplaceTapped()),
            ),
            const SizedBox(height: 20),
            const DashboardStepHeader(
              stepNumber: 2,
              title: 'Run the match engine',
            ),
            const SizedBox(height: 10),
            _MatchEngineActions(isBusy: state.isMatchEngineBusy),
            if (state.isMatchEngineBusy) ...[
              const SizedBox(height: 8),
              const LinearProgressIndicator(color: DashboardTheme.navy),
            ],
            const SizedBox(height: 20),
            RecommendationsStatsCard(
              stats: state.dashboardStats,
              loading: state.statsLoading,
              error: state.statsError,
            ),
            const SizedBox(height: 20),
            _DashboardTabs(selected: state.selectedTab),
            const SizedBox(height: 12),
            _TabContent(state: state),
          ],
        );
      },
    );
  }
}

class _MatchEngineActions extends StatelessWidget {
  const _MatchEngineActions({required this.isBusy});

  final bool isBusy;

  static final _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  );

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DashboardBloc>();

    Widget findJobsButton({required bool fullWidth}) {
      return SizedBox(
        width: fullWidth ? double.infinity : null,
        child: FilledButton.icon(
          onPressed: isBusy
              ? null
              : () => bloc.add(const DashboardFindPerfectJobs()),
          icon: const Icon(Icons.track_changes_outlined, size: 20),
          label: const Text(
            'Find My Perfect Jobs',
            textAlign: TextAlign.center,
          ),
          style: FilledButton.styleFrom(
            backgroundColor: DashboardTheme.navy,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            shape: _buttonShape,
          ),
        ),
      );
    }

    Widget enhanceButton({required bool fullWidth}) {
      return SizedBox(
        width: fullWidth ? double.infinity : null,
        child: OutlinedButton.icon(
          onPressed:
              isBusy ? null : () => bloc.add(const DashboardEnhanceWithAi()),
          icon: const Icon(Icons.auto_awesome_outlined,
              size: 20, color: DashboardTheme.navy),
          label: const Text(
            'Enhance with AI Feedback',
            textAlign: TextAlign.center,
            style: TextStyle(color: DashboardTheme.navy),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: DashboardTheme.navy,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            side: const BorderSide(color: DashboardTheme.cardBorder),
            shape: _buttonShape,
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
              findJobsButton(fullWidth: true),
              const SizedBox(height: 12),
              enhanceButton(fullWidth: true),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: findJobsButton(fullWidth: false)),
            const SizedBox(width: 12),
            Expanded(child: enhanceButton(fullWidth: false)),
          ],
        );
      },
    );
  }
}

class _DashboardTabs extends StatelessWidget {
  const _DashboardTabs({required this.selected});

  final DashboardTab selected;

  static const _labels = {
    DashboardTab.jobMatches: 'Job Matches',
    DashboardTab.rankingComparison: 'Ranking Comparison',
    DashboardTab.aiResumeInsights: 'AI Resume Insights',
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: DashboardTab.values.map((tab) {
          final isSelected = tab == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(_labels[tab]!),
              selected: isSelected,
              onSelected: (_) => context
                  .read<DashboardBloc>()
                  .add(DashboardTabSelected(tab)),
              selectedColor: DashboardTheme.surfaceBlue,
              labelStyle: TextStyle(
                color: isSelected ? DashboardTheme.navy : DashboardTheme.muted,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              side: BorderSide(
                color: isSelected ? DashboardTheme.navy : DashboardTheme.cardBorder,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: DashboardTheme.surfaceBlue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x401E459B)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(message, style: const TextStyle(color: DashboardTheme.navy)),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: const Icon(Icons.close, color: DashboardTheme.navy),
          ),
        ],
      ),
    );
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent({required this.state});

  final DashboardState state;

  @override
  Widget build(BuildContext context) {
    switch (state.selectedTab) {
      case DashboardTab.jobMatches:
        if (state.recommendationsLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: LinearProgressIndicator(color: DashboardTheme.navy),
          );
        }
        if (state.recommendationsError != null) {
          return Text(
            state.recommendationsError!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          );
        }
        return Column(
          children: [
            ...state.jobMatches.map(
              (job) => JobMatchCard(
                job: job,
                expanded: state.expandedJobIds.contains(job.id),
                rating: state.jobRatings[job.id] ?? 3,
                feedbackSubmitted: state.feedbackSubmittedIds.contains(job.id),
                feedbackSubmitting: state.feedbackSubmittingJobId == job.id,
                onExpandToggle: () => context
                    .read<DashboardBloc>()
                    .add(DashboardJobExpandToggled(job.id)),
                onRatingChanged: (rating) => context
                    .read<DashboardBloc>()
                    .add(DashboardJobRatingChanged(job.id, rating)),
                onSubmitFeedback: () => context
                    .read<DashboardBloc>()
                    .add(DashboardSubmitFeedback(job.id)),
              ),
            ),
            if (state.feedbackError != null)
              Text(
                state.feedbackError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        );
      case DashboardTab.rankingComparison:
        return RankingComparisonSection(entries: dashboardRankingEntries);
      case DashboardTab.aiResumeInsights:
        return const AiResumeInsightsSection();
    }
  }
}
