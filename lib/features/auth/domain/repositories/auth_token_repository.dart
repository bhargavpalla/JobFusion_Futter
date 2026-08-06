import '../models/stored_auth.dart';
import '../models/user_role.dart';

abstract class AuthTokenRepository {
  Future<void> saveSession({
    required String accessToken,
    required UserRole role,
  });

  Future<void> clear();

  Future<StoredAuth?> getCurrentSession();
}
