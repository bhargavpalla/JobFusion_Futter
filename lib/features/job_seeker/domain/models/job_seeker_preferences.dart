class JobSeekerPreferences {
  const JobSeekerPreferences({
    required this.location,
    required this.desiredSalary,
    required this.yearsExperience,
    required this.locationWeightPercent,
    required this.salaryWeightPercent,
    required this.experienceWeightPercent,
  });

  final String location;
  final String desiredSalary;
  final String yearsExperience;
  final int locationWeightPercent;
  final int salaryWeightPercent;
  final int experienceWeightPercent;
}

class UpdatePreferencesRequest {
  const UpdatePreferencesRequest({
    required this.location,
    required this.desiredSalary,
    required this.yearsExperience,
    required this.locationWeightPercent,
    required this.salaryWeightPercent,
    required this.experienceWeightPercent,
  });

  final String location;
  final String desiredSalary;
  final String yearsExperience;
  final int locationWeightPercent;
  final int salaryWeightPercent;
  final int experienceWeightPercent;
}
