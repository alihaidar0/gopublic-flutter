import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'my_profile_screen_event.dart';
part 'my_profile_screen_state.dart';

class MyProfileScreenBloc extends Bloc<MyProfileScreenEvent, MyProfileScreenState> {
  MyProfileScreenBloc() : super(MyProfileScreenInitial()) {
    on<MyProfileScreenEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
