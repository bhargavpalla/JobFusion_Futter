/// Copy and metrics for the splash screen (parity with Android `SplashScreenDefaults`).
abstract class SplashConstants {
  SplashConstants._();
  static const String appName = 'JobFusion';
  static const String logoInitials = 'JF';

  static const String heading =
      'Hiring, reimagined with AI that actually learns from feedback.';

  static const String subHeading =
      'Join candidates and recruiters using JobFusion to match smarter, '
      'faster, and with clear ranking intelligence.';

  static const Duration displayDuration = Duration(seconds: 3);

  static const List<SplashStat> stats = [
    SplashStat(value: '92%', label: 'AVG MATCH'),
    SplashStat(value: '48K+', label: 'JOBS INDEXED'),
    SplashStat(value: '3.2x', label: 'FASTER SHORTLISTING'),
  ];
}

class SplashStat {
  const SplashStat({required this.value, required this.label});

  final String value;
  final String label;
}
