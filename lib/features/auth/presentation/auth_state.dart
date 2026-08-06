import 'package:equatable/equatable.dart';

import '../domain/auth_field.dart';
import '../domain/models/auth_models.dart';
import '../domain/models/user_role.dart';

class AuthState extends Equatable {
  const AuthState({
    this.isLoginMode = true,
    this.sessionRole,
    this.selectedRole = UserRole.jobSeeker,
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.retypePassword = '',
    this.salaryType = SalaryType.range,
    this.currency = Currency.inr,
    this.period = SalaryPeriod.perYear,
    this.minSalary = '',
    this.maxSalary = '',
    this.expectedSalary = '',
    this.additionalDetails = '',
    this.isLoading = false,
    this.fieldErrors = const {},
    this.errorMessage,
    this.successMessage,
  });

  final bool isLoginMode;
  final UserRole? sessionRole;
  final UserRole selectedRole;
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String retypePassword;
  final SalaryType salaryType;
  final Currency currency;
  final SalaryPeriod period;
  final String minSalary;
  final String maxSalary;
  final String expectedSalary;
  final String additionalDetails;
  final bool isLoading;
  final Map<AuthField, String> fieldErrors;
  final String? errorMessage;
  final String? successMessage;

  AuthState copyWith({
    bool? isLoginMode,
    UserRole? sessionRole,
    bool clearSessionRole = false,
    UserRole? selectedRole,
    String? fullName,
    String? email,
    String? phone,
    String? password,
    String? retypePassword,
    SalaryType? salaryType,
    Currency? currency,
    SalaryPeriod? period,
    String? minSalary,
    String? maxSalary,
    String? expectedSalary,
    String? additionalDetails,
    bool? isLoading,
    Map<AuthField, String>? fieldErrors,
    String? errorMessage,
    bool clearErrorMessage = false,
    String? successMessage,
    bool clearSuccessMessage = false,
  }) {
    return AuthState(
      isLoginMode: isLoginMode ?? this.isLoginMode,
      sessionRole:
          clearSessionRole ? null : (sessionRole ?? this.sessionRole),
      selectedRole: selectedRole ?? this.selectedRole,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      retypePassword: retypePassword ?? this.retypePassword,
      salaryType: salaryType ?? this.salaryType,
      currency: currency ?? this.currency,
      period: period ?? this.period,
      minSalary: minSalary ?? this.minSalary,
      maxSalary: maxSalary ?? this.maxSalary,
      expectedSalary: expectedSalary ?? this.expectedSalary,
      additionalDetails: additionalDetails ?? this.additionalDetails,
      isLoading: isLoading ?? this.isLoading,
      fieldErrors: fieldErrors ?? this.fieldErrors,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      successMessage:
          clearSuccessMessage ? null : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props => [
        isLoginMode,
        sessionRole,
        selectedRole,
        fullName,
        email,
        phone,
        password,
        retypePassword,
        salaryType,
        currency,
        period,
        minSalary,
        maxSalary,
        expectedSalary,
        additionalDetails,
        isLoading,
        fieldErrors,
        errorMessage,
        successMessage,
      ];
}
