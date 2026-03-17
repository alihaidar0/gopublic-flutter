import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

import '../../../../models/models.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(const RegisterState()) {
    on<RegisterNameChanged>(_onNameChanged);
    on<RegisterNameUnfocused>(_onNameUnfocused);
    on<RegisterEmailChanged>(_onEmailChanged);
    on<RegisterEmailUnfocused>(_onEmailUnfocused);
    on<RegisterPhoneNumberChanged>(_onPhoneNumberChanged);
    on<RegisterPhoneNumberUnfocused>(_onPhoneNumberUnfocused);
    on<RegisterPasswordChanged>(_onPasswordChanged);
    on<RegisterPasswordUnfocused>(_onPasswordUnfocused);
    on<RegisterConfirmPasswordChanged>(_onConfirmPasswordChanged);
    on<RegisterConfirmPasswordUnfocused>(_onConfirmPasswordUnfocused);
    on<RegisterFormSubmitted>(_onFormSubmitted);
    on<NavigateToSignInScreen>(_navigateToSignInScreen);
  }

  @override
  void onTransition(Transition<RegisterEvent, RegisterState> transition) {
    print(transition);
    super.onTransition(transition);
  }

  /// Name
  void _onNameChanged(
    RegisterNameChanged event,
    Emitter<RegisterState> emit,
  ) {
    final name = Name.dirty(event.name);
    emit(state.copyWith(
      name: name.valid ? name : const Name.pure(),
      status: Formz.validate([
        name,
        state.email,
        state.phoneNumber,
        state.password,
        state.confirmPassword
      ]),
    ));
  }

  void _onNameUnfocused(
      RegisterNameUnfocused event, Emitter<RegisterState> emit) {
    final name = Name.dirty(state.name.value);
    emit(state.copyWith(
      name: name,
      status: Formz.validate([
        name,
        state.email,
        state.phoneNumber,
        state.password,
        state.confirmPassword
      ]),
    ));
  }

  ///Email
  void _onEmailChanged(
      RegisterEmailChanged event, Emitter<RegisterState> emit) {
    final email = Email.dirty(event.email);
    emit(state.copyWith(
      email: email.valid ? email : Email.pure(event.email),
      status: Formz.validate([
        state.name,
        email,
        state.phoneNumber,
        state.password,
        state.confirmPassword
      ]),
    ));
  }

  void _onEmailUnfocused(
      RegisterEmailUnfocused event, Emitter<RegisterState> emit) {
    final email = Email.dirty(state.email.value);
    emit(state.copyWith(
      email: email,
      status: Formz.validate([
        state.name,
        email,
        state.phoneNumber,
        state.password,
        state.confirmPassword
      ]),
    ));
  }

  ///Phone Number
  void _onPhoneNumberChanged(
      RegisterPhoneNumberChanged event, Emitter<RegisterState> emit) {
    final phoneNumber = PhoneNumber.dirty(event.phoneNumber);
    emit(state.copyWith(
      phoneNumber:
          phoneNumber.valid ? phoneNumber : PhoneNumber.pure(event.phoneNumber),
      status: Formz.validate([
        state.name,
        state.email,
        phoneNumber,
        state.password,
        state.confirmPassword
      ]),
    ));
  }

  void _onPhoneNumberUnfocused(
    RegisterPhoneNumberUnfocused event,
    Emitter<RegisterState> emit,
  ) {
    final phoneNumber = PhoneNumber.dirty(state.phoneNumber.value);
    emit(state.copyWith(
      phoneNumber: phoneNumber,
      status: Formz.validate([
        state.name,
        state.email,
        phoneNumber,
        state.password,
        state.confirmPassword
      ]),
    ));
  }

  /// Password
  void _onPasswordChanged(
      RegisterPasswordChanged event, Emitter<RegisterState> emit) {
    final password = Password.dirty(event.password);
    emit(state.copyWith(
      password: password.valid ? password : Password.pure(event.password),
      status: Formz.validate([
        state.name,
        state.email,
        state.phoneNumber,
        password,
        state.confirmPassword
      ]),
    ));
  }

  void _onPasswordUnfocused(
    RegisterPasswordUnfocused event,
    Emitter<RegisterState> emit,
  ) {
    final password = Password.dirty(state.password.value);
    emit(state.copyWith(
      password: password,
      status: Formz.validate([
        state.name,
        state.email,
        state.phoneNumber,
        password,
        state.confirmPassword
      ]),
    ));
  }

  /// Confirm Password
  void _onConfirmPasswordChanged(
      RegisterConfirmPasswordChanged event, Emitter<RegisterState> emit) {
    final password = ConfirmPassword.dirty(
        password: state.password.value, value: event.confirmPassword);
    print('confirm is valid ${password.valid}');
    emit(state.copyWith(
      confirmPassword: password.valid ? password : const ConfirmPassword.pure(),
      status: Formz.validate([
        state.name,
        state.email,
        state.phoneNumber,
        state.password,
        password
      ]),
    ));
  }

  void _onConfirmPasswordUnfocused(
    RegisterConfirmPasswordUnfocused event,
    Emitter<RegisterState> emit,
  ) {
    final confirmPassword = ConfirmPassword.dirty(
        password: state.password.value, value: state.confirmPassword.value);
    emit(state.copyWith(
      confirmPassword: confirmPassword,
      status: Formz.validate([
        state.name,
        state.email,
        state.phoneNumber,
        state.password,
        confirmPassword
      ]),
    ));
  }

  ///Submit
  void _onFormSubmitted(
      RegisterFormSubmitted event, Emitter<RegisterState> emit) async {
    if (state.status.isValidated) {
      emit(state.copyWith(status: FormzStatus.submissionInProgress));
      await Future<void>.delayed(const Duration(seconds: 1));
      emit(state.copyWith(status: FormzStatus.submissionSuccess));
    }
  }

  /// Navigation
  void _navigateToSignInScreen(
      NavigateToSignInScreen event, Emitter<RegisterState> emit) async {
    emit(state);
  }
}
