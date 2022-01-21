part of 'setting_bloc.dart';

class SettingState extends Equatable {
  final Locale locale;

  const SettingState({required this.locale});

  @override
  List<Object?> get props => [locale];
}
