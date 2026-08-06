import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models/stored_auth.dart';
import '../domain/models/user_role.dart';
import '../domain/repositories/auth_token_repository.dart';

class SharedPrefsAuthTokenRepository implements AuthTokenRepository {
  static const _accessTokenKey = 'access_token';
  static const _sessionRoleKey = 'session_role';

  @override
  Future<void> saveSession({
    required String accessToken,
    required UserRole role,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessTokenKey, accessToken);
    await prefs.setString(_sessionRoleKey, role.storageKey);
  }

  @override
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessTokenKey);
    await prefs.remove(_sessionRoleKey);
  }

  @override
  Future<StoredAuth?> getCurrentSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_accessTokenKey);
    if (token == null) return null;

    final role = UserRoleStorage.fromStorage(prefs.getString(_sessionRoleKey)) ??
        UserRole.jobSeeker;

    return StoredAuth(accessToken: token, role: role);
  }
}
