enum UserRole {
  jobSeeker,
  recruiter,
}

extension UserRoleStorage on UserRole {
  String get storageKey => name;

  static UserRole? fromStorage(String? value) {
    if (value == null) return null;
    for (final role in UserRole.values) {
      if (role.name == value) return role;
    }
    return null;
  }
}
