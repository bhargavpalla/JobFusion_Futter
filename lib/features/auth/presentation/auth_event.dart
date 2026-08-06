import 'package:equatable/equatable.dart';

import '../domain/models/auth_models.dart';
import '../domain/models/user_role.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthStarted extends AuthEvent {
  const AuthStarted();
}

class AuthModeToggled extends AuthEvent {
  const AuthModeToggled(this.isLogin);

  final bool isLogin;

  @override
  List<Object?> get props => [isLogin];
}

class AuthRoleSelected extends AuthEvent {
  const AuthRoleSelected(this.role);

  final UserRole role;

  @override
  List<Object?> get props => [role];
}

class AuthFullNameChanged extends AuthEvent {
  const AuthFullNameChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthEmailChanged extends AuthEvent {
  const AuthEmailChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthPhoneChanged extends AuthEvent {
  const AuthPhoneChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthPasswordChanged extends AuthEvent {
  const AuthPasswordChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthRetypePasswordChanged extends AuthEvent {
  const AuthRetypePasswordChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthSalaryTypeChanged extends AuthEvent {
  const AuthSalaryTypeChanged(this.value);

  final SalaryType value;

  @override
  List<Object?> get props => [value];
}

class AuthCurrencyChanged extends AuthEvent {
  const AuthCurrencyChanged(this.value);

  final Currency value;

  @override
  List<Object?> get props => [value];
}

class AuthPeriodChanged extends AuthEvent {
  const AuthPeriodChanged(this.value);

  final SalaryPeriod value;

  @override
  List<Object?> get props => [value];
}

class AuthMinSalaryChanged extends AuthEvent {
  const AuthMinSalaryChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthMaxSalaryChanged extends AuthEvent {
  const AuthMaxSalaryChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthExpectedSalaryChanged extends AuthEvent {
  const AuthExpectedSalaryChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthAdditionalDetailsChanged extends AuthEvent {
  const AuthAdditionalDetailsChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class AuthLoginSubmitted extends AuthEvent {
  const AuthLoginSubmitted();
}

class AuthSignupSubmitted extends AuthEvent {
  const AuthSignupSubmitted();
}
