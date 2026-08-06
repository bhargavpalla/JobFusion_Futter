import 'package:flutter/material.dart';

import '../auth/auth_dependencies.dart';
import '../auth/domain/models/user_role.dart';

/// Temporary home until recruiter / job seeker dashboards are built.
class RoleHomePlaceholder extends StatelessWidget {
  const RoleHomePlaceholder({
    super.key,
    required this.role,
    required this.onSignedOut,
  });

  final UserRole role;
  final VoidCallback onSignedOut;

  String get _title {
    switch (role) {
      case UserRole.jobSeeker:
        return 'Job seeker home';
      case UserRole.recruiter:
        return 'Recruiter home';
    }
  }

  String get _subtitle {
    switch (role) {
      case UserRole.jobSeeker:
        return 'Next: Job seeker dashboard';
      case UserRole.recruiter:
        return 'Next: Recruiter dashboard';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        actions: [
          TextButton(
            onPressed: () async {
              await AuthDependencies.clearSession();
              onSignedOut();
            },
            child: const Text('Sign out'),
          ),
        ],
      ),
      body: Center(
        child: Text(_subtitle),
      ),
    );
  }
}
