import '../../../../core/result/operation_result.dart';
import '../models/auth_models.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  const SignupUseCase(this._repository);

  final AuthRepository _repository;

  Future<OperationResult<void>> call(SignupRequest request) {
    return _repository.signup(request);
  }
}
