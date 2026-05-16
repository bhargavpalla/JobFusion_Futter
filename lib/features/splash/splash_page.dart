import 'package:flutter/material.dart';

import 'splash_constants.dart';
import 'splash_screen.dart';

/// Hosts [SplashScreen] and advances after [SplashConstants.displayDuration].
///
/// Session restore (job seeker / recruiter) will be wired here when auth
/// storage is implemented in a later feature.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(SplashConstants.displayDuration, () {
      if (!mounted) return;
      widget.onFinished();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SplashScreen(),
    );
  }
}
