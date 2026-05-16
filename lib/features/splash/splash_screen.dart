import 'package:flutter/material.dart';

import '../../core/theme/job_fusion_colors.dart';
import 'splash_constants.dart';

/// Full-screen splash UI matching the Android `SplashScreen` composable.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  static const double _horizontalPadding = 24;
  static const double _verticalPadding = 28;
  static const double _compactWidthBreakpoint = 360;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            JobFusionColors.splashGradientStart,
            JobFusionColors.splashGradientEnd,
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: _horizontalPadding,
            vertical: _verticalPadding,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final headingStyle = constraints.maxWidth < _compactWidthBreakpoint
                  ? Theme.of(context).textTheme.headlineMedium
                  : Theme.of(context).textTheme.headlineLarge;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _SplashHeader(),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: _SplashContent(headingStyle: headingStyle),
                    ),
                  ),
                  const _SplashStatsRow(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SplashHeader extends StatelessWidget {
  const _SplashHeader();

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
          color: JobFusionColors.splashPrimaryText,
        );

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: JobFusionColors.splashLogoBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            SplashConstants.logoInitials,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: JobFusionColors.splashPrimaryText,
                ),
          ),
        ),
        const SizedBox(width: 12),
        Text(SplashConstants.appName, style: titleStyle),
      ],
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent({required this.headingStyle});

  final TextStyle? headingStyle;

  @override
  Widget build(BuildContext context) {
    final bodyStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: JobFusionColors.splashSecondaryText,
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          SplashConstants.heading,
          style: headingStyle?.copyWith(
            fontWeight: FontWeight.bold,
            color: JobFusionColors.splashPrimaryText,
          ),
        ),
        const SizedBox(height: 20),
        Text(SplashConstants.subHeading, style: bodyStyle),
      ],
    );
  }
}

class _SplashStatsRow extends StatelessWidget {
  const _SplashStatsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < SplashConstants.stats.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(child: _StatItem(stat: SplashConstants.stats[i])),
        ],
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.stat});

  final SplashStat stat;

  @override
  Widget build(BuildContext context) {
    final valueStyle = Theme.of(context).textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: JobFusionColors.splashPrimaryText,
        );
    final labelStyle = Theme.of(context).textTheme.labelMedium?.copyWith(
          color: JobFusionColors.splashSecondaryText,
        );

    return Column(
      children: [
        Text(stat.value, style: valueStyle, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text(
          stat.label,
          style: labelStyle,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
