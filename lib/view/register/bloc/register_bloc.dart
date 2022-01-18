import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

import '../models/models.dart';

part 'register_event.dart';

part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(const RegisterState()) {
    on<RegisterUsernameChanged>(_onUsernameChanged);
    on<RegisterUsernameUnfocused>(_onUsernameUnfocused);
    on<RegisterEmailChanged>(_onEmailChanged);
    on<RegisterEmailUnfocused>(_onEmailUnfocused);
    on<RegisterPasswordChanged>(_onPasswordChanged);
    on<RegisterPasswordUnfocused>(_onPasswordUnfocused);
    on<RegisterFormSubmitted>(_onFormSubmitted);
  }

  @override
  void onTransition(Transition<RegisterEvent, RegisterState> transition) {
    print(transition);
    super.onTransition(transition);
  }

  void _onUsernameChanged(
    RegisterUsernameChanged event,
    Emitter<RegisterState> emit,
  ) {
    final username = Username.dirty(event.username);
    emit(state.copyWith(
      username: username,
      status: Formz.validate([username, state.email, state.password]),
    ));
  }

  void _onUsernameUnfocused(
      RegisterUsernameUnfocused event, Emitter<RegisterState> emit) {
    final username = Username.dirty(state.username.value);
    emit(state.copyWith(
      username: username,
      status: Formz.validate([username, state.email, state.password]),
    ));
  }

  void _onEmailChanged(
      RegisterEmailChanged event, Emitter<RegisterState> emit) {
    final email = Email.dirty(event.email);
    emit(state.copyWith(
      email: email.valid ? email : Email.pure(event.email),
      status: Formz.validate([state.username, email, state.password]),
    ));
  }

  void _onEmailUnfocused(
      RegisterEmailUnfocused event, Emitter<RegisterState> emit) {
    final email = Email.dirty(state.email.value);
    emit(state.copyWith(
      email: email,
      status: Formz.validate([state.username, email, state.password]),
    ));
  }

  void _onPasswordChanged(
      RegisterPasswordChanged event, Emitter<RegisterState> emit) {
    final password = Password.dirty(event.password);
    emit(state.copyWith(
      password: password.valid ? password : Password.pure(event.password),
      status: Formz.validate([state.username, state.email, password]),
    ));
  }

  void _onPasswordUnfocused(
    RegisterPasswordUnfocused event,
    Emitter<RegisterState> emit,
  ) {
    final password = Password.dirty(state.password.value);
    emit(state.copyWith(
      password: password,
      status: Formz.validate([state.username, state.email, password]),
    ));
  }

  void _onFormSubmitted(
      RegisterFormSubmitted event, Emitter<RegisterState> emit) async {
    final username = Username.dirty(state.username.value);
    final email = Email.dirty(state.email.value);
    final password = Password.dirty(state.password.value);
    emit(state.copyWith(
      username: username,
      email: email,
      password: password,
      status: Formz.validate([username, email, password]),
    ));
    if (state.status.isValidated) {
      emit(state.copyWith(status: FormzStatus.submissionInProgress));
      await Future<void>.delayed(const Duration(seconds: 1));
      emit(state.copyWith(status: FormzStatus.submissionSuccess));
    }
  }
}
