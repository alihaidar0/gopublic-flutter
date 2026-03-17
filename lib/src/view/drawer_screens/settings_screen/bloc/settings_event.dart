part of 'settings_bloc.dart';

@immutable
abstract class SettingsEvent extends Equatable {}

class ChangeLocale extends SettingsEvent {
  final Locale locale;

  ChangeLocale(this.locale);

  @override
  List<Object?> get props => [locale];
}

class ChangeTheme extends SettingsEvent {
  @override
  List<Object?> get props => [];
}
