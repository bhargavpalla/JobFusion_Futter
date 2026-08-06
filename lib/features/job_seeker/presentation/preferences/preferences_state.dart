import 'package:equatable/equatable.dart';

class PreferencesState extends Equatable {
  const PreferencesState({
    this.location = '',
    this.desiredSalary = '',
    this.yearsExperience = '',
    this.locationWeightPercent = 30,
    this.salaryWeightPercent = 40,
    this.experienceWeightPercent = 30,
    this.isLoading = false,
    this.isSaving = false,
    this.errorMessage,
    this.saveSuccessMessage,
  });

  final String location;
  final String desiredSalary;
  final String yearsExperience;
  final int locationWeightPercent;
  final int salaryWeightPercent;
  final int experienceWeightPercent;
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final String? saveSuccessMessage;

  PreferencesState copyWith({
    String? location,
    String? desiredSalary,
    String? yearsExperience,
    int? locationWeightPercent,
    int? salaryWeightPercent,
    int? experienceWeightPercent,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    bool clearError = false,
    String? saveSuccessMessage,
    bool clearSuccess = false,
  }) {
    return PreferencesState(
      location: location ?? this.location,
      desiredSalary: desiredSalary ?? this.desiredSalary,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      locationWeightPercent:
          locationWeightPercent ?? this.locationWeightPercent,
      salaryWeightPercent: salaryWeightPercent ?? this.salaryWeightPercent,
      experienceWeightPercent:
          experienceWeightPercent ?? this.experienceWeightPercent,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      saveSuccessMessage:
          clearSuccess ? null : (saveSuccessMessage ?? this.saveSuccessMessage),
    );
  }

  @override
  List<Object?> get props => [
        location,
        desiredSalary,
        yearsExperience,
        locationWeightPercent,
        salaryWeightPercent,
        experienceWeightPercent,
        isLoading,
        isSaving,
        errorMessage,
        saveSuccessMessage,
      ];
}
