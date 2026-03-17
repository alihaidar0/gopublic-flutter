import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../../../../theme/theme.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc()
      : super(SettingsState(
          locale: const Locale('ar', ''),
          isLightThemeOn: true,
          themeData: lightTheme,
        )) {
    on<ChangeLocale>((event, emit) {
      emit(SettingsState(
        locale: event.locale,
        isLightThemeOn: true,
        themeData: lightTheme,
      ));
    });
    on<ChangeTheme>((event, emit) {
      emit(SettingsState(
        locale: const Locale('ar', ''),
        isLightThemeOn: true,
        themeData: lightTheme,
      ));
    });
  }
}
