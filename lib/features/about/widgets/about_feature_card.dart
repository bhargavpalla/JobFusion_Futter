import 'package:flutter/material.dart';

import '../../../core/theme/about_theme.dart';
import '../about_constants.dart';

class AboutFeatureCard extends StatelessWidget {
  const AboutFeatureCard({super.key, required this.feature});

  final AboutFeature feature;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AboutTheme.cardRadius),
        border: Border.all(color: AboutTheme.cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AboutTheme.iconBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                feature.icon,
                color: AboutTheme.iconTint,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    feature.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AboutTheme.cardTitle,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    feature.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AboutTheme.body,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
