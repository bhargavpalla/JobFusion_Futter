import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../auth_dependencies.dart';
import '../domain/models/user_role.dart';
import 'auth_bloc.dart';
import 'auth_event.dart';
import 'auth_screen.dart';
import 'auth_state.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({
    super.key,
    required this.onAuthenticated,
    required this.onAboutTap,
  });

  final ValueChanged<UserRole> onAuthenticated;
  final VoidCallback onAboutTap;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          AuthDependencies.createBloc()..add(const AuthStarted()),
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) =>
            previous.sessionRole != current.sessionRole &&
            current.sessionRole != null,
        listener: (context, state) {
          onAuthenticated(state.sessionRole!);
        },
        child: AuthScreen(onAboutTap: onAboutTap),
      ),
    );
  }
}
