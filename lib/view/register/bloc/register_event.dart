part of 'register_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

class RegisterUsernameChanged extends RegisterEvent {
  const RegisterUsernameChanged({required this.username});

  final String username;

  @override
  List<Object> get props => [username];
}

class RegisterUsernameUnfocused extends RegisterEvent {}

class RegisterEmailChanged extends RegisterEvent {
  const RegisterEmailChanged({required this.email});

  final String email;

  @override
  List<Object> get props => [email];
}

class RegisterEmailUnfocused extends RegisterEvent {}

class RegisterPasswordChanged extends RegisterEvent {
  const RegisterPasswordChanged({required this.password});

  final String password;

  @override
  List<Object> get props => [password];
}

class RegisterPasswordUnfocused extends RegisterEvent {}

class RegisterFormSubmitted extends RegisterEvent {}
