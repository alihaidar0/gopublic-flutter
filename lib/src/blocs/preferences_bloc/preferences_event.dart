part of 'preferences_bloc.dart';

@immutable
abstract class PreferencesEvent extends Equatable {}

class ChangeLocale extends PreferencesEvent {
  final Locale locale;

  ChangeLocale(this.locale);

  @override
  List<Object?> get props => [locale];
}
