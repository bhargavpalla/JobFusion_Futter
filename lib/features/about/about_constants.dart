import 'package:flutter/material.dart';

class AboutFeature {
  const AboutFeature({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

/// Static copy for the About screen (parity with Android `AboutScreen`).
abstract class AboutConstants {
  AboutConstants._();

  static const String pillLabel = 'About JobFusion';
  static const String headline = 'Built for the future of hiring';
  static const String description =
      'JobFusion is an AI-powered platform that connects talented candidates '
      'with the right opportunities and helps recruiters find the right people '
      'faster. It combines semantic matching, ATS scoring, and feedback-aware '
      're-ranking into one elegant workspace.';

  static const String backButtonLabel = 'Back to Home';
  static const String footerTagline =
      'ENGINEERED TO SHAPE THE FUTURE OF HIRING';

  static const List<AboutFeature> features = [
    AboutFeature(
      icon: Icons.description_outlined,
      title: 'Resume Analysis',
      description:
          'Instant ATS scoring, skill extraction, and personalized feedback '
          'to make every resume stand out.',
    ),
    AboutFeature(
      icon: Icons.search_outlined,
      title: 'Job Recommendations',
      description:
          'Jobs ranked by location, salary, and experience fit weighted '
          'the way you care about them.',
    ),
    AboutFeature(
      icon: Icons.group_outlined,
      title: 'Recruiter Tools',
      description:
          'Upload a JD, rank candidates, filter by salary/experience, and '
          'export a clean shortlist in minutes.',
    ),
    AboutFeature(
      icon: Icons.trending_up_outlined,
      title: 'Ranking Intelligence',
      description:
          'NDCG, Spearman, and reorder metrics show exactly how feedback '
          'is sharpening your results.',
    ),
  ];
}
