import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

import '../../../../models/models.dart';

part 'my_profile_screen_event.dart';
part 'my_profile_screen_state.dart';

class MyProfileScreenBloc
    extends Bloc<MyProfileScreenEvent, MyProfileScreenState> {
  MyProfileScreenBloc() : super(const MyProfileScreenState()) {
    on<MyProfileNameChanged>(_onNameChanged);
    on<MyProfileEmailChanged>(_onEmailChanged);
    on<MyProfilePhoneNumberChanged>(_onPhoneNumberChanged);
  }

  /// Name
  void _onNameChanged(
    MyProfileNameChanged event,
    Emitter<MyProfileScreenState> emit,
  ) {
    final name = Name.dirty(event.name);
    emit(state.copyWith(
      name: name.valid ? name : const Name.pure(),
      status: Formz.validate([
        name,
        state.email,
        state.phoneNumber,
      ]),
    ));
  }

  ///Email
  void _onEmailChanged(
      MyProfileEmailChanged event, Emitter<MyProfileScreenState> emit) {
    final email = Email.dirty(event.email);
    emit(state.copyWith(
      email: email.valid ? email : Email.pure(event.email),
      status: Formz.validate([
        state.name,
        email,
        state.phoneNumber,
      ]),
    ));
  }

  ///Phone Number
  void _onPhoneNumberChanged(
      MyProfilePhoneNumberChanged event, Emitter<MyProfileScreenState> emit) {
    final phoneNumber = PhoneNumber.dirty(event.phoneNumber);
    emit(state.copyWith(
      phoneNumber:
          phoneNumber.valid ? phoneNumber : PhoneNumber.pure(event.phoneNumber),
      status: Formz.validate([
        state.name,
        state.email,
        phoneNumber,
      ]),
    ));
  }
}
