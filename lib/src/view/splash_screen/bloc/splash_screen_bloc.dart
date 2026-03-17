import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'splash_screen_event.dart';
part 'splash_screen_state.dart';

class SplashScreenBloc extends Bloc<SplashScreenEvent, SplashScreenState> {
  SplashScreenBloc() : super(Initial()) {
    on<SplashScreenEvent>(
      (event, emit) async {
        if (event is NavigateToHomeScreenEvent) {
          emit(
            Loading(),
          );
          await Future.delayed(
            const Duration(seconds: 4),
          );
          emit(
            Loaded(),
          );
        }
      },
    );
  }
}
