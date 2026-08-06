import '../../../../core/result/operation_result.dart';
import '../models/auth_models.dart';

abstract class AuthRepository {
  Future<OperationResult<LoginResult>> login({
    required String email,
    required String password,
  });

  Future<OperationResult<void>> signup(SignupRequest request);
}
