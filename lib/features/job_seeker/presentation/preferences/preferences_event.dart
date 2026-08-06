import 'package:equatable/equatable.dart';

abstract class PreferencesEvent extends Equatable {
  const PreferencesEvent();

  @override
  List<Object?> get props => [];
}

class PreferencesStarted extends PreferencesEvent {
  const PreferencesStarted();
}

class PreferencesLocationChanged extends PreferencesEvent {
  const PreferencesLocationChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class PreferencesDesiredSalaryChanged extends PreferencesEvent {
  const PreferencesDesiredSalaryChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class PreferencesYearsExperienceChanged extends PreferencesEvent {
  const PreferencesYearsExperienceChanged(this.value);

  final String value;

  @override
  List<Object?> get props => [value];
}

class PreferencesLocationWeightChanged extends PreferencesEvent {
  const PreferencesLocationWeightChanged(this.percent);

  final int percent;

  @override
  List<Object?> get props => [percent];
}

class PreferencesSalaryWeightChanged extends PreferencesEvent {
  const PreferencesSalaryWeightChanged(this.percent);

  final int percent;

  @override
  List<Object?> get props => [percent];
}

class PreferencesExperienceWeightChanged extends PreferencesEvent {
  const PreferencesExperienceWeightChanged(this.percent);

  final int percent;

  @override
  List<Object?> get props => [percent];
}

class PreferencesSaveClicked extends PreferencesEvent {
  const PreferencesSaveClicked();
}
