import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  SettingBloc() : super(const SettingState(locale: Locale("ar", ""))) {
    on<SettingEvent>((event, emit) {
      if (event is ChangeLocale) {
        emit(SettingState(locale: event.locale));
      }
    });
  }
}
