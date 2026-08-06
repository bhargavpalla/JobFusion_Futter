import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/auth_theme.dart';
import '../domain/auth_field.dart';
import '../domain/models/auth_models.dart';
import '../domain/models/user_role.dart';
import 'auth_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'widgets/auth_widgets.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key, required this.onAboutTap});

  final VoidCallback onAboutTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.sessionRole != null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AuthTheme.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AuthToggleTab(
                    options: const ['Log in', 'Create account'],
                    selectedIndex: state.isLoginMode ? 0 : 1,
                    onSelected: (index) => context.read<AuthBloc>().add(
                          AuthModeToggled(index == 0),
                        ),
                  ),
                  const SizedBox(height: AuthTheme.sectionSpacing),
                  if (state.isLoginMode)
                    _LoginForm(state: state, onAboutTap: onAboutTap)
                  else
                    _SignupForm(state: state),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({required this.state, required this.onAboutTap});

  final AuthState state;
  final VoidCallback onAboutTap;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AuthBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthSectionTitle(
          title: 'Welcome back',
          subtitle: 'Log in to continue to your JobFusion workspace.',
        ),
        const SizedBox(height: AuthTheme.sectionSpacing),
        AuthTextField(
          label: 'Email',
          value: state.email,
          placeholder: 'you@company.com',
          keyboardType: TextInputType.emailAddress,
          errorText: state.fieldErrors[AuthField.email],
          onChanged: (value) => bloc.add(AuthEmailChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthPasswordField(
          label: 'Password',
          value: state.password,
          errorText: state.fieldErrors[AuthField.password],
          onChanged: (value) => bloc.add(AuthPasswordChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthStatusMessage(
          errorMessage: state.errorMessage,
          successMessage: state.successMessage,
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthPrimaryButton(
          text: state.isLoading ? 'Loading...' : 'Log in',
          enabled: !state.isLoading,
          onPressed: () => bloc.add(const AuthLoginSubmitted()),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthFooterLink(
          prefix: 'New here?',
          action: 'Create an account',
          onTap: () => bloc.add(const AuthModeToggled(false)),
        ),
        const SizedBox(height: AuthTheme.sectionSpacing),
        AuthAboutCard(onTap: onAboutTap),
      ],
    );
  }
}

class _SignupForm extends StatelessWidget {
  const _SignupForm({required this.state});

  final AuthState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AuthBloc>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthSectionTitle(
          title: 'Create your account',
          subtitle:
              "A few details and you're in - it takes less than a minute.",
        ),
        const SizedBox(height: AuthTheme.sectionSpacing),
        AuthToggleTab(
          title: 'I am a',
          options: const ['Job Seeker', 'Recruiter'],
          selectedIndex: state.selectedRole == UserRole.jobSeeker ? 0 : 1,
          onSelected: (index) => bloc.add(
            AuthRoleSelected(
              index == 0 ? UserRole.jobSeeker : UserRole.recruiter,
            ),
          ),
        ),
        const SizedBox(height: AuthTheme.sectionSpacing),
        AuthTextField(
          label: 'Full name',
          value: state.fullName,
          placeholder: 'Jane Doe',
          errorText: state.fieldErrors[AuthField.fullName],
          onChanged: (value) => bloc.add(AuthFullNameChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthTextField(
          label: 'Email',
          value: state.email,
          placeholder: 'you@company.com',
          keyboardType: TextInputType.emailAddress,
          errorText: state.fieldErrors[AuthField.email],
          onChanged: (value) => bloc.add(AuthEmailChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthTextField(
          label: 'Phone',
          value: state.phone,
          placeholder: '(123) 456-7890',
          keyboardType: TextInputType.phone,
          errorText: state.fieldErrors[AuthField.phone],
          onChanged: (value) => bloc.add(AuthPhoneChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthPasswordField(
          label: 'Password',
          value: state.password,
          errorText: state.fieldErrors[AuthField.password],
          onChanged: (value) => bloc.add(AuthPasswordChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthPasswordField(
          label: 'Retype password',
          value: state.retypePassword,
          errorText: state.fieldErrors[AuthField.retypePassword],
          onChanged: (value) => bloc.add(AuthRetypePasswordChanged(value)),
        ),
        if (state.selectedRole == UserRole.jobSeeker) ...[
          const SizedBox(height: AuthTheme.sectionSpacing),
          _SalarySection(state: state),
        ],
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthTextField(
          label: 'Additional details (optional)',
          value: state.additionalDetails,
          placeholder:
              'Tell us a bit about yourself or your company...',
          maxLines: 4,
          onChanged: (value) => bloc.add(AuthAdditionalDetailsChanged(value)),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthStatusMessage(
          errorMessage: state.errorMessage,
          successMessage: state.successMessage,
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthPrimaryButton(
          text: state.isLoading ? 'Loading...' : 'Create account',
          enabled: !state.isLoading,
          onPressed: () => bloc.add(const AuthSignupSubmitted()),
        ),
        const SizedBox(height: AuthTheme.fieldSpacing),
        AuthFooterLink(
          prefix: 'Already have an account?',
          action: 'Log in',
          onTap: () => bloc.add(const AuthModeToggled(true)),
        ),
      ],
    );
  }
}

class _SalarySection extends StatelessWidget {
  const _SalarySection({required this.state});

  final AuthState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<AuthBloc>();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AuthTheme.salarySectionBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AuthTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AuthSectionTitle(
            title: 'SALARY EXPECTATION',
            subtitle: '',
          ),
          const SizedBox(height: AuthTheme.fieldSpacing),
          Row(
            children: [
              Expanded(
                child: AuthDropdownField<SalaryType>(
                  label: 'Type',
                  options: SalaryType.values,
                  value: state.salaryType,
                  labelBuilder: salaryTypeLabel,
                  onChanged: (value) => bloc.add(AuthSalaryTypeChanged(value)),
                ),
              ),
              const SizedBox(width: AuthTheme.fieldSpacing),
              Expanded(
                child: AuthDropdownField<Currency>(
                  label: 'Currency',
                  options: Currency.values,
                  value: state.currency,
                  labelBuilder: (value) => value.label,
                  onChanged: (value) => bloc.add(AuthCurrencyChanged(value)),
                ),
              ),
            ],
          ),
          const SizedBox(height: AuthTheme.fieldSpacing),
          AuthDropdownField<SalaryPeriod>(
            label: 'Period',
            options: SalaryPeriod.values,
            value: state.period,
            labelBuilder: (value) => value.label,
            onChanged: (value) => bloc.add(AuthPeriodChanged(value)),
          ),
          const SizedBox(height: AuthTheme.fieldSpacing),
          if (state.salaryType == SalaryType.range)
            Row(
              children: [
                Expanded(
                  child: AuthTextField(
                    label: 'Min salary',
                    value: state.minSalary,
                    placeholder: 'e.g. 800000',
                    prefixText: '₹ ',
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    errorText: state.fieldErrors[AuthField.minSalary],
                    onChanged: (value) => bloc.add(AuthMinSalaryChanged(value)),
                  ),
                ),
                const SizedBox(width: AuthTheme.fieldSpacing),
                Expanded(
                  child: AuthTextField(
                    label: 'Max salary',
                    value: state.maxSalary,
                    placeholder: 'e.g. 1500000',
                    prefixText: '₹ ',
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    errorText: state.fieldErrors[AuthField.maxSalary],
                    onChanged: (value) => bloc.add(AuthMaxSalaryChanged(value)),
                  ),
                ),
              ],
            )
          else if (state.salaryType == SalaryType.fixed)
            AuthTextField(
              label: 'Expected salary',
              value: state.expectedSalary,
              placeholder: 'e.g. 1200000',
              prefixText: '₹ ',
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              errorText: state.fieldErrors[AuthField.expectedSalary],
              onChanged: (value) =>
                  bloc.add(AuthExpectedSalaryChanged(value)),
            ),
        ],
      ),
    );
  }
}
