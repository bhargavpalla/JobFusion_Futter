import 'package:flutter/material.dart';

import 'core/theme/auth_theme.dart';
import 'features/about/about_page.dart';
import 'features/auth/domain/models/user_role.dart';
import 'features/auth/presentation/auth_page.dart';
import 'features/job_seeker/presentation/job_seeker_shell.dart';
import 'features/recruiter/presentation/recruiter_shell.dart';
import 'features/splash/splash_page.dart';

class JobFusionApp extends StatefulWidget {
  const JobFusionApp({super.key});

  @override
  State<JobFusionApp> createState() => _JobFusionAppState();
}

class _JobFusionAppState extends State<JobFusionApp> {
  bool _showSplash = true;
  bool _showAbout = false;
  UserRole? _activeRole;

  void _onSplashFinished(UserRole? restoredRole) {
    setState(() {
      _showSplash = false;
      _activeRole = restoredRole;
    });
  }

  void _onAuthenticated(UserRole role) {
    setState(() {
      _activeRole = role;
      _showAbout = false;
    });
  }

  void _onSignedOut() {
    setState(() {
      _activeRole = null;
      _showAbout = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobFusion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AuthTheme.brand,
          brightness: Brightness.light,
        ),
      ),
      home: _buildHome(),
    );
  }

  Widget _buildHome() {
    if (_showSplash) {
      return SplashPage(onFinished: _onSplashFinished);
    }

    if (_showAbout) {
      return AboutPage(onBack: () => setState(() => _showAbout = false));
    }

    if (_activeRole == UserRole.jobSeeker) {
      return JobSeekerShell(onSignedOut: _onSignedOut);
    }

    if (_activeRole == UserRole.recruiter) {
      return RecruiterShell(onSignedOut: _onSignedOut);
    }

    return AuthPage(
      onAuthenticated: _onAuthenticated,
      onAboutTap: () => setState(() => _showAbout = true),
    );
  }
}
