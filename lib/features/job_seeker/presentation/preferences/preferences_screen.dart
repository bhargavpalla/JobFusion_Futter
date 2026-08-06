import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/preferences_theme.dart';
import 'preferences_bloc.dart';
import 'preferences_event.dart';
import 'preferences_state.dart';
import 'widgets/preferences_widgets.dart';

class PreferencesScreen extends StatelessWidget {
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PreferencesBloc, PreferencesState>(
      builder: (context, state) {
        final bloc = context.read<PreferencesBloc>();

        if (state.isLoading && state.location.isEmpty) {
          return const ColoredBox(
            color: PreferencesTheme.background,
            child: Center(
              child: CircularProgressIndicator(color: PreferencesTheme.brand),
            ),
          );
        }

        return ColoredBox(
          color: PreferencesTheme.background,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              Text(
                'Your preferences',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 14),
              PreferenceInputCard(
                label: 'Location',
                value: state.location,
                icon: Icons.location_on_outlined,
                onChanged: (v) => bloc.add(PreferencesLocationChanged(v)),
              ),
              const SizedBox(height: 14),
              PreferenceInputCard(
                label: 'Desired salary',
                value: state.desiredSalary,
                icon: Icons.currency_rupee,
                prefixText: '₹ ',
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (v) => bloc.add(PreferencesDesiredSalaryChanged(v)),
              ),
              const SizedBox(height: 14),
              PreferenceInputCard(
                label: 'Years of experience',
                value: state.yearsExperience,
                icon: Icons.work_outline,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (v) =>
                    bloc.add(PreferencesYearsExperienceChanged(v)),
              ),
              const SizedBox(height: 14),
              const Divider(color: PreferencesTheme.sliderInactive, height: 24),
              Text(
                'Match weights',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Higher values prioritize that signal in recommendations.',
                style: TextStyle(color: PreferencesTheme.labelMuted, fontSize: 13),
              ),
              const SizedBox(height: 12),
              PreferenceWeightSlider(
                label: 'Location',
                percent: state.locationWeightPercent,
                onChanged: (p) => bloc.add(PreferencesLocationWeightChanged(p)),
              ),
              PreferenceWeightSlider(
                label: 'Salary',
                percent: state.salaryWeightPercent,
                onChanged: (p) => bloc.add(PreferencesSalaryWeightChanged(p)),
              ),
              PreferenceWeightSlider(
                label: 'Experience',
                percent: state.experienceWeightPercent,
                onChanged: (p) =>
                    bloc.add(PreferencesExperienceWeightChanged(p)),
              ),
              const SizedBox(height: 16),
              if (state.errorMessage != null)
                Text(
                  state.errorMessage!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (state.saveSuccessMessage != null)
                Text(
                  state.saveSuccessMessage!,
                  style: const TextStyle(color: PreferencesTheme.success),
                ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isLoading || state.isSaving
                      ? null
                      : () => bloc.add(const PreferencesSaveClicked()),
                  style: FilledButton.styleFrom(
                    backgroundColor: PreferencesTheme.brand,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    state.isSaving ? 'Saving…' : 'Save',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              if (state.isLoading) ...[
                const SizedBox(height: 12),
                const Text(
                  'Loading…',
                  style: TextStyle(color: PreferencesTheme.labelMuted),
                ),
              ],
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}
