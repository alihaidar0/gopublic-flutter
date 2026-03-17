part of 'sign_in_bloc.dart';

abstract class SignInEvent extends Equatable {
  const SignInEvent();

  @override
  List<Object?> get props => [];
}

/// Phone Number
class SignInPhoneNumberChanged extends SignInEvent {
  const SignInPhoneNumberChanged({required this.phoneNumber});

  final String phoneNumber;

  @override
  List<Object> get props => [phoneNumber];
}

class SignInPhoneNumberUnfocused extends SignInEvent {}

/// Password
class SignInPasswordChanged extends SignInEvent {
  const SignInPasswordChanged({required this.password});

  final String password;

  @override
  List<Object> get props => [password];
}

class SignInPasswordUnfocused extends SignInEvent {}

class SignInShowHidePassword extends SignInEvent {}
