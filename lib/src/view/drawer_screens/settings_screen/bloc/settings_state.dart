part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  final Locale locale;
  final bool isLightThemeOn;
  final ThemeData themeData;

  const SettingsState({
    required this.locale,
    required this.isLightThemeOn,
    required this.themeData,
  });

  @override
  List<Object?> get props => [locale, isLightThemeOn, themeData];
}
