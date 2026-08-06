import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../job_seeker_dependencies.dart';
import 'preferences_screen.dart';

class PreferencesPage extends StatelessWidget {
  const PreferencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => JobSeekerDependencies.createPreferencesBloc(),
      child: const PreferencesScreen(),
    );
  }
}
