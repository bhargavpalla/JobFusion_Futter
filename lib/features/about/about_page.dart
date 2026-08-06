import 'package:flutter/material.dart';

import 'about_screen.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AboutScreen(onBackToHome: onBack),
    );
  }
}
