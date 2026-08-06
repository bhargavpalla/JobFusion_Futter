import 'package:flutter/material.dart';

import '../../core/theme/about_theme.dart';
import '../../core/theme/auth_theme.dart';
import 'about_constants.dart';
import 'widgets/about_feature_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key, required this.onBackToHome});

  final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AboutTheme.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AboutTheme.horizontalPadding,
            vertical: AboutTheme.verticalPadding,
          ),
          child: Column(
            children: [
              _PillLabel(),
              const SizedBox(height: AboutTheme.sectionSpacing),
              Text(
                AboutConstants.headline,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AboutTheme.headline,
                    ),
              ),
              const SizedBox(height: AboutTheme.sectionSpacing),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  AboutConstants.description,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AboutTheme.body,
                      ),
                ),
              ),
              const SizedBox(height: AboutTheme.sectionSpacing),
              for (final feature in AboutConstants.features) ...[
                AboutFeatureCard(feature: feature),
                const SizedBox(height: AboutTheme.sectionSpacing),
              ],
              const SizedBox(height: 8),
              FractionallySizedBox(
                widthFactor: 0.62,
                child: FilledButton(
                  onPressed: onBackToHome,
                  style: FilledButton.styleFrom(
                    backgroundColor: AuthTheme.brand,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AboutTheme.buttonRadius),
                    ),
                  ),
                  child: Text(
                    AboutConstants.backButtonLabel,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AboutConstants.footerTagline,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AboutTheme.footer,
                      letterSpacing: 0.3,
                    ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillLabel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: AboutTheme.pillBackground,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AboutTheme.pillBorder),
      ),
      child: Text(
        AboutConstants.pillLabel,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AboutTheme.pillText,
            ),
      ),
    );
  }
}
