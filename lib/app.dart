import 'package:flutter/material.dart';

import 'features/splash/splash_page.dart';

class JobFusionApp extends StatefulWidget {
  const JobFusionApp({super.key});

  @override
  State<JobFusionApp> createState() => _JobFusionAppState();
}

class _JobFusionAppState extends State<JobFusionApp> {
  bool _showSplash = true;

  void _onSplashFinished() {
    setState(() => _showSplash = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobFusion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123E96),
          brightness: Brightness.dark,
        ),
      ),
      home: _showSplash
          ? SplashPage(onFinished: _onSplashFinished)
          : const _AppShellPlaceholder(),
    );
  }
}

/// Temporary shell until auth / role routes are implemented.
class _AppShellPlaceholder extends StatelessWidget {
  const _AppShellPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Next: Login & Sign up'),
      ),
    );
  }
}
