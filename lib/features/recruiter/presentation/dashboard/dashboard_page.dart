import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../recruiter_dependencies.dart';
import 'dashboard_screen.dart';

class RecruiterDashboardPage extends StatelessWidget {
  const RecruiterDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RecruiterDependencies.createDashboardBloc(),
      child: const RecruiterDashboardScreen(),
    );
  }
}
