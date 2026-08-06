import 'user_role.dart';

enum SalaryType { range, fixed, negotiable }

enum SalaryPeriod {
  perYear('Per Year'),
  perMonth('Per Month'),
  perHour('Per Hour');

  const SalaryPeriod(this.label);
  final String label;
}

enum Currency {
  inr('INR (₹)');

  const Currency(this.label);
  final String label;
}

class LoginResult {
  const LoginResult({required this.accessToken});

  final String accessToken;
}

class SignupRequest {
  const SignupRequest({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    required this.salaryType,
    required this.currency,
    required this.period,
    this.minSalary,
    this.maxSalary,
    this.expectedSalary,
    this.additionalDetails,
  });

  final String fullName;
  final String email;
  final String phone;
  final String password;
  final UserRole role;
  final SalaryType salaryType;
  final Currency currency;
  final SalaryPeriod period;
  final int? minSalary;
  final int? maxSalary;
  final int? expectedSalary;
  final String? additionalDetails;
}
