import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

import '../../../../models/models.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc() : super(const SignInState()) {
    on<SignInPhoneNumberChanged>(_onPhoneNumberChanged);
    on<SignInPhoneNumberUnfocused>(_onPhoneNumberUnfocused);
    on<SignInPasswordChanged>(_onPasswordChanged);
    on<SignInPasswordUnfocused>(_onPasswordUnfocused);
  }

  ///Phone Number
  void _onPhoneNumberChanged(
      SignInPhoneNumberChanged event, Emitter<SignInState> emit) {
    final phoneNumber = PhoneNumber.dirty(event.phoneNumber);
    emit(state.copyWith(
      phoneNumber:
          phoneNumber.valid ? phoneNumber : PhoneNumber.pure(event.phoneNumber),
      status: Formz.validate([
        phoneNumber,
        state.password,
      ]),
    ));
  }

  void _onPhoneNumberUnfocused(
    SignInPhoneNumberUnfocused event,
    Emitter<SignInState> emit,
  ) {
    final phoneNumber = PhoneNumber.dirty(state.phoneNumber.value);
    emit(state.copyWith(
      phoneNumber: phoneNumber,
      status: Formz.validate([
        phoneNumber,
        state.password,
      ]),
    ));
  }

  /// Password
  void _onPasswordChanged(
      SignInPasswordChanged event, Emitter<SignInState> emit) {
    final password = Password.dirty(event.password);
    emit(state.copyWith(
      password: password.valid ? password : Password.pure(event.password),
      status: Formz.validate([
        state.phoneNumber,
        password,
      ]),
    ));
  }

  void _onPasswordUnfocused(
    SignInPasswordUnfocused event,
    Emitter<SignInState> emit,
  ) {
    final password = Password.dirty(state.password.value);
    emit(state.copyWith(
      password: password,
      status: Formz.validate([
        state.phoneNumber,
        password,
      ]),
    ));
  }
}
