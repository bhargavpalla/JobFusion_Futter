import 'auth_field.dart';
import 'models/auth_models.dart';
import 'models/user_role.dart';

class AuthValidator {
  AuthValidationResult validateLogin({
    required String email,
    required String password,
  }) {
    final errors = <AuthField, String>{};
    if (!email.contains('@')) {
      errors[AuthField.email] = 'Enter a valid email';
    }
    if (password.length < 6) {
      errors[AuthField.password] = 'Password must be at least 6 characters';
    }
    return AuthValidationResult(errors);
  }

  AuthValidationResult validateSignup(SignupValidationInput input) {
    final errors = <AuthField, String>{};
    if (input.fullName.isEmpty) {
      errors[AuthField.fullName] = 'Full name is required';
    }
    if (!input.email.contains('@')) {
      errors[AuthField.email] = 'Enter a valid email';
    }
    if (input.phone.length < 10) {
      errors[AuthField.phone] = 'Enter a valid phone number';
    }
    if (input.password.length < 6) {
      errors[AuthField.password] = 'Password must be at least 6 characters';
    }
    if (input.password != input.retypePassword) {
      errors[AuthField.retypePassword] = 'Passwords do not match';
    }

    if (input.selectedRole == UserRole.recruiter) {
      return AuthValidationResult(errors);
    }

    switch (input.salaryType) {
      case SalaryType.range:
        if (input.minSalary.isEmpty) {
          errors[AuthField.minSalary] = 'Enter min salary';
        }
        if (input.maxSalary.isEmpty) {
          errors[AuthField.maxSalary] = 'Enter max salary';
        }
        break;
      case SalaryType.fixed:
        if (input.expectedSalary.isEmpty) {
          errors[AuthField.expectedSalary] = 'Enter expected salary';
        }
        break;
      case SalaryType.negotiable:
        break;
    }

    return AuthValidationResult(errors);
  }
}

class SignupValidationInput {
  const SignupValidationInput({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.retypePassword,
    required this.selectedRole,
    required this.salaryType,
    required this.minSalary,
    required this.maxSalary,
    required this.expectedSalary,
  });

  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String retypePassword;
  final UserRole selectedRole;
  final SalaryType salaryType;
  final String minSalary;
  final String maxSalary;
  final String expectedSalary;
}

class AuthValidationResult {
  const AuthValidationResult(this.fieldErrors);

  final Map<AuthField, String> fieldErrors;

  bool get isValid => fieldErrors.isEmpty;

  String? get firstError =>
      fieldErrors.isEmpty ? null : fieldErrors.values.first;
}
