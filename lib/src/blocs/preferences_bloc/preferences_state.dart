part of 'preferences_bloc.dart';

class PreferencesState extends Equatable {
  final Locale locale;

  const PreferencesState({required this.locale});

  @override
  List<Object?> get props => [locale];
}