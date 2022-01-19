import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

part 'preferences_event.dart';

part 'preferences_state.dart';

class PreferencesBloc extends Bloc<PreferencesEvent, PreferencesState> {
  PreferencesBloc() : super(const PreferencesState(locale: Locale('en'))) {
    on<PreferencesEvent>((event, emit) {
      if (event is ChangeLocale)
        {
          emit(PreferencesState(locale: event.locale));
        }
    });
  }
}
