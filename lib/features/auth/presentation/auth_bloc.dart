import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/fake_auth_repository.dart';
import '../domain/auth_field.dart';
import '../domain/auth_validator.dart';
import '../domain/models/auth_models.dart';
import '../domain/models/user_role.dart';
import '../domain/repositories/auth_token_repository.dart';
import '../domain/usecases/login_use_case.dart';
import '../domain/usecases/signup_use_case.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase loginUseCase,
    required SignupUseCase signupUseCase,
    required AuthTokenRepository tokenRepository,
    required AuthValidator validator,
  })  : _loginUseCase = loginUseCase,
        _signupUseCase = signupUseCase,
        _tokenRepository = tokenRepository,
        _validator = validator,
        super(const AuthState()) {
    on<AuthStarted>(_onStarted);
    on<AuthModeToggled>(_onModeToggled);
    on<AuthRoleSelected>(_onRoleSelected);
    on<AuthFullNameChanged>(_onFullNameChanged);
    on<AuthEmailChanged>(_onEmailChanged);
    on<AuthPhoneChanged>(_onPhoneChanged);
    on<AuthPasswordChanged>(_onPasswordChanged);
    on<AuthRetypePasswordChanged>(_onRetypePasswordChanged);
    on<AuthSalaryTypeChanged>(_onSalaryTypeChanged);
    on<AuthCurrencyChanged>(_onCurrencyChanged);
    on<AuthPeriodChanged>(_onPeriodChanged);
    on<AuthMinSalaryChanged>(_onMinSalaryChanged);
    on<AuthMaxSalaryChanged>(_onMaxSalaryChanged);
    on<AuthExpectedSalaryChanged>(_onExpectedSalaryChanged);
    on<AuthAdditionalDetailsChanged>(_onAdditionalDetailsChanged);
    on<AuthLoginSubmitted>(_onLoginSubmitted);
    on<AuthSignupSubmitted>(_onSignupSubmitted);
  }

  final LoginUseCase _loginUseCase;
  final SignupUseCase _signupUseCase;
  final AuthTokenRepository _tokenRepository;
  final AuthValidator _validator;

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) async {
    final session = await _tokenRepository.getCurrentSession();
    if (session?.role == UserRole.recruiter) {
      emit(state.copyWith(sessionRole: UserRole.recruiter));
    }
  }

  void _onModeToggled(AuthModeToggled event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        isLoginMode: event.isLogin,
        fieldErrors: {},
        clearErrorMessage: true,
        clearSuccessMessage: true,
        clearSessionRole: true,
      ),
    );
  }

  void _onRoleSelected(AuthRoleSelected event, Emitter<AuthState> emit) {
    if (event.role == UserRole.recruiter) {
      emit(
        state.copyWith(
          selectedRole: event.role,
          minSalary: '',
          maxSalary: '',
          expectedSalary: '',
          fieldErrors: Map<AuthField, String>.from(state.fieldErrors)
            ..remove(AuthField.minSalary)
            ..remove(AuthField.maxSalary)
            ..remove(AuthField.expectedSalary),
        ),
      );
      return;
    }
    emit(state.copyWith(selectedRole: event.role));
  }

  void _onFullNameChanged(AuthFullNameChanged event, Emitter<AuthState> emit) {
    _clearField(emit, AuthField.fullName, fullName: event.value);
  }

  void _onEmailChanged(AuthEmailChanged event, Emitter<AuthState> emit) {
    _clearField(emit, AuthField.email, email: event.value);
  }

  void _onPhoneChanged(AuthPhoneChanged event, Emitter<AuthState> emit) {
    _clearField(emit, AuthField.phone, phone: event.value);
  }

  void _onPasswordChanged(AuthPasswordChanged event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        password: event.value,
        fieldErrors: Map<AuthField, String>.from(state.fieldErrors)
          ..remove(AuthField.password)
          ..remove(AuthField.retypePassword),
      ),
    );
  }

  void _onRetypePasswordChanged(
    AuthRetypePasswordChanged event,
    Emitter<AuthState> emit,
  ) {
    _clearField(emit, AuthField.retypePassword, retypePassword: event.value);
  }

  void _onSalaryTypeChanged(
    AuthSalaryTypeChanged event,
    Emitter<AuthState> emit,
  ) {
    emit(
      state.copyWith(
        salaryType: event.value,
        minSalary: '',
        maxSalary: '',
        expectedSalary: '',
        fieldErrors: Map<AuthField, String>.from(state.fieldErrors)
          ..remove(AuthField.minSalary)
          ..remove(AuthField.maxSalary)
          ..remove(AuthField.expectedSalary),
      ),
    );
  }

  void _onCurrencyChanged(AuthCurrencyChanged event, Emitter<AuthState> emit) {
    emit(state.copyWith(currency: event.value));
  }

  void _onPeriodChanged(AuthPeriodChanged event, Emitter<AuthState> emit) {
    emit(state.copyWith(period: event.value));
  }

  void _onMinSalaryChanged(AuthMinSalaryChanged event, Emitter<AuthState> emit) {
    _clearField(
      emit,
      AuthField.minSalary,
      minSalary: event.value.replaceAll(RegExp(r'[^0-9]'), ''),
    );
  }

  void _onMaxSalaryChanged(AuthMaxSalaryChanged event, Emitter<AuthState> emit) {
    _clearField(
      emit,
      AuthField.maxSalary,
      maxSalary: event.value.replaceAll(RegExp(r'[^0-9]'), ''),
    );
  }

  void _onExpectedSalaryChanged(
    AuthExpectedSalaryChanged event,
    Emitter<AuthState> emit,
  ) {
    _clearField(
      emit,
      AuthField.expectedSalary,
      expectedSalary: event.value.replaceAll(RegExp(r'[^0-9]'), ''),
    );
  }

  void _onAdditionalDetailsChanged(
    AuthAdditionalDetailsChanged event,
    Emitter<AuthState> emit,
  ) {
    emit(state.copyWith(additionalDetails: event.value));
  }

  Future<void> _onLoginSubmitted(
    AuthLoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final email = state.email.trim();
    final validation = _validator.validateLogin(
      email: email,
      password: state.password,
    );
    if (!validation.isValid) {
      emit(
        state.copyWith(
          fieldErrors: validation.fieldErrors,
          errorMessage: validation.firstError,
          clearSuccessMessage: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isLoading: true,
        fieldErrors: {},
        clearErrorMessage: true,
        clearSuccessMessage: true,
      ),
    );

    final result =
        await _loginUseCase(email: email, password: state.password);
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: result.errorMessage ?? 'Unable to login',
        ),
      );
      return;
    }

    final role = _resolveLoginRole(email);
    await _tokenRepository.saveSession(
      accessToken: result.data!.accessToken,
      role: role,
    );

    emit(
      state.copyWith(
        isLoading: false,
        successMessage: 'Login successful',
        sessionRole: role,
      ),
    );
  }

  Future<void> _onSignupSubmitted(
    AuthSignupSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    final validation = _validator.validateSignup(
      SignupValidationInput(
        fullName: state.fullName.trim(),
        email: state.email.trim(),
        phone: state.phone.trim(),
        password: state.password,
        retypePassword: state.retypePassword,
        selectedRole: state.selectedRole,
        salaryType: state.salaryType,
        minSalary: state.minSalary,
        maxSalary: state.maxSalary,
        expectedSalary: state.expectedSalary,
      ),
    );
    if (!validation.isValid) {
      emit(
        state.copyWith(
          fieldErrors: validation.fieldErrors,
          errorMessage: validation.firstError,
          clearSuccessMessage: true,
        ),
      );
      return;
    }

    final request = SignupRequest(
      fullName: state.fullName.trim(),
      email: state.email.trim(),
      phone: state.phone.trim(),
      password: state.password,
      role: state.selectedRole,
      salaryType: state.salaryType,
      currency: state.currency,
      period: state.period,
      minSalary: int.tryParse(state.minSalary),
      maxSalary: int.tryParse(state.maxSalary),
      expectedSalary: int.tryParse(state.expectedSalary),
      additionalDetails: state.additionalDetails.trim().isEmpty
          ? null
          : state.additionalDetails.trim(),
    );

    emit(
      state.copyWith(
        isLoading: true,
        fieldErrors: {},
        clearErrorMessage: true,
        clearSuccessMessage: true,
      ),
    );

    final result = await _signupUseCase(request);
    if (!result.isSuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: result.errorMessage ?? 'Unable to create account',
        ),
      );
      return;
    }

    await _tokenRepository.saveSession(
      accessToken: _localSignupToken(request.email),
      role: state.selectedRole,
    );

    emit(
      state.copyWith(
        isLoading: false,
        successMessage: 'Account created successfully',
        sessionRole: state.selectedRole,
      ),
    );
  }

  UserRole _resolveLoginRole(String email) {
    if (email.trim().toLowerCase() == FakeAuthRepository.dummyRecruiterEmail) {
      return UserRole.recruiter;
    }
    return UserRole.jobSeeker;
  }

  String _localSignupToken(String email) =>
      'local-signup-${email.trim().toLowerCase().hashCode}';

  void _clearField(
    Emitter<AuthState> emit,
    AuthField field, {
    String? fullName,
    String? email,
    String? phone,
    String? retypePassword,
    String? minSalary,
    String? maxSalary,
    String? expectedSalary,
  }) {
    final errors = Map<AuthField, String>.from(state.fieldErrors)
      ..remove(field);
    emit(
      state.copyWith(
        fullName: fullName,
        email: email,
        phone: phone,
        retypePassword: retypePassword,
        minSalary: minSalary,
        maxSalary: maxSalary,
        expectedSalary: expectedSalary,
        fieldErrors: errors,
      ),
    );
  }
}
