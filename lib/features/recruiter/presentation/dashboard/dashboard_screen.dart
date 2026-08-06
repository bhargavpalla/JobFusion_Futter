import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/recruiter_theme.dart';
import 'dashboard_bloc.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';
import 'widgets/recruiter_dashboard_widgets.dart';

class RecruiterDashboardScreen extends StatefulWidget {
  const RecruiterDashboardScreen({super.key});

  @override
  State<RecruiterDashboardScreen> createState() => _RecruiterDashboardScreenState();
}

class _RecruiterDashboardScreenState extends State<RecruiterDashboardScreen> {
  RecruiterDashboardTab _selectedTab = RecruiterDashboardTab.candidateRanking;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecruiterDashboardBloc, RecruiterDashboardState>(
      builder: (context, state) {
        final bloc = context.read<RecruiterDashboardBloc>();

        return ColoredBox(
          color: RecruiterTheme.background,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Smart Candidate Ranking Dashboard',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Feedback-aware ranking with live intelligence metrics',
                style: TextStyle(color: RecruiterTheme.muted),
              ),
              const SizedBox(height: 14),
              RecruiterJdControlsCard(
                jobDescriptionText: state.controls.jobDescriptionText,
                uploadedJdFileName: state.controls.uploadedJdFileName,
                uploadStatusText: state.uploadStatusText,
                onJobDescriptionChanged: (v) =>
                    bloc.add(RecruiterJobDescriptionChanged(v)),
                onUploadTapped: () => bloc.add(const RecruiterUploadJdTapped()),
              ),
              const SizedBox(height: 14),
              RecruiterSmartFiltersRow(
                controls: state.controls,
                onTopKChanged: (v) => bloc.add(RecruiterTopKChanged(v)),
                onMaxSalaryChanged: (v) =>
                    bloc.add(RecruiterMaxSalaryChanged(v)),
                onMinExperienceChanged: (v) =>
                    bloc.add(RecruiterMinExperienceChanged(v)),
                onLocationChanged: (v) =>
                    bloc.add(RecruiterLocationChanged(v)),
              ),
              const SizedBox(height: 14),
              RecruiterStatsRow(stats: state.stats),
              const SizedBox(height: 14),
              RecruiterRankingPanel(
                selectedTab: _selectedTab,
                onTabChanged: (tab) => setState(() => _selectedTab = tab),
                isRankingBusy: state.isRankingBusy,
                isRunningRanking: state.isRunningRanking,
                isEnhancingRanking: state.isEnhancingRanking,
                isLoading: state.isLoading,
                rankings: state.rankings,
                selectedCandidateId: state.selectedCandidate?.candidateId,
                onRunRanking: () => bloc.add(const RecruiterRunRanking()),
                onEnhanceRanking: () =>
                    bloc.add(const RecruiterEnhanceRanking()),
                onCandidateTap: (c) =>
                    bloc.add(RecruiterCandidateSelected(c)),
              ),
              if (state.enhanceStatusText != null) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFFAF5),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFD1FADF)),
                  ),
                  child: Text(
                    state.enhanceStatusText!,
                    style: const TextStyle(
                      color: Color(0xFF067647),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
              if (state.errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  state.errorMessage!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
