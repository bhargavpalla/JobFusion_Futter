import 'data/fake_auth_repository.dart';
import 'data/shared_prefs_auth_token_repository.dart';
import 'domain/auth_validator.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/auth_token_repository.dart';
import 'domain/usecases/login_use_case.dart';
import 'domain/usecases/signup_use_case.dart';
import 'presentation/auth_bloc.dart';

/// Simple composition root for the auth feature.
class AuthDependencies {
  AuthDependencies._();

  static final AuthRepository authRepository = FakeAuthRepository();
  static final AuthTokenRepository tokenRepository =
      SharedPrefsAuthTokenRepository();

  static AuthBloc createBloc() {
    return AuthBloc(
      loginUseCase: LoginUseCase(authRepository),
      signupUseCase: SignupUseCase(authRepository),
      tokenRepository: tokenRepository,
      validator: AuthValidator(),
    );
  }

  static Future<void> clearSession() => tokenRepository.clear();
}
