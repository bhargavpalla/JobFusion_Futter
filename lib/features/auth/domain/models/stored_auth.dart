import 'user_role.dart';

class StoredAuth {
  const StoredAuth({
    required this.accessToken,
    required this.role,
  });

  final String accessToken;
  final UserRole role;
}
