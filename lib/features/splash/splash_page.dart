import 'package:flutter/material.dart';

import '../auth/auth_dependencies.dart';
import '../auth/domain/models/user_role.dart';
import 'splash_constants.dart';
import 'splash_screen.dart';

/// Hosts [SplashScreen], restores session, then advances after 3 seconds.
class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
    required this.onFinished,
  });

  final void Function(UserRole? restoredRole) onFinished;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final session = await AuthDependencies.tokenRepository.getCurrentSession();
    await Future<void>.delayed(SplashConstants.displayDuration);
    if (!mounted) return;
    widget.onFinished(session?.role);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SplashScreen(),
    );
  }
}
