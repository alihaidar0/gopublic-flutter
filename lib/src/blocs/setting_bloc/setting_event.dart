part of 'setting_bloc.dart';

@immutable
abstract class SettingEvent extends Equatable {}

class ChangeLocale extends SettingEvent {
  final Locale locale;

  ChangeLocale(this.locale);

  @override
  List<Object?> get props => [locale];
}
