import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../job_seeker_dependencies.dart';
import 'dashboard_screen.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => JobSeekerDependencies.createDashboardBloc(),
      child: const DashboardScreen(),
    );
  }
}
