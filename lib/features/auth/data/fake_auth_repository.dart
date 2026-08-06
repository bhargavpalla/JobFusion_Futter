import '../../../core/result/operation_result.dart';
import '../domain/models/auth_models.dart';
import '../domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  static const dummyJobSeekerEmail = 'movva@gmail.com';
  static const dummyJobSeekerPassword = 'Test@123';
  static const dummyRecruiterEmail = 'bhargav@gmail.com';
  static const dummyRecruiterPassword = 'test@123';

  @override
  Future<OperationResult<LoginResult>> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    final normalized = email.trim().toLowerCase();

    if (normalized == dummyJobSeekerEmail &&
        password == dummyJobSeekerPassword) {
      return const OperationResult.success(
        LoginResult(
          accessToken:
              'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJqb2JzZWVrZXIiLCJtb2RlIjoiZmFrZSJ9.signature',
        ),
      );
    }

    if (normalized == dummyRecruiterEmail &&
        password == dummyRecruiterPassword) {
      return const OperationResult.success(
        LoginResult(
          accessToken:
              'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJyZWNydWl0ZXIiLCJtb2RlIjoiZmFrZSJ9.signature',
        ),
      );
    }

    return const OperationResult.failure(
      'Invalid email or password. Dummy job seeker: $dummyJobSeekerEmail / '
      '$dummyJobSeekerPassword, recruiter: $dummyRecruiterEmail / '
      '$dummyRecruiterPassword',
    );
  }

  @override
  Future<OperationResult<void>> signup(SignupRequest request) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (request.email.contains('@') && request.password.length >= 6) {
      return const OperationResult.success(null);
    }
    return const OperationResult.failure('Please check your signup details');
  }
}
