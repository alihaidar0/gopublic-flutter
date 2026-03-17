part of 'register_bloc.dart';

abstract class RegisterEvent extends Equatable {
  const RegisterEvent();

  @override
  List<Object?> get props => [];
}

/// Name
class RegisterNameChanged extends RegisterEvent {
  const RegisterNameChanged({required this.name});

  final String name;

  @override
  List<Object> get props => [name];
}

class RegisterNameUnfocused extends RegisterEvent {}

/// Email
class RegisterEmailChanged extends RegisterEvent {
  const RegisterEmailChanged({required this.email});

  final String email;

  @override
  List<Object> get props => [email];
}

class RegisterEmailUnfocused extends RegisterEvent {}

/// Phone Number
class RegisterPhoneNumberChanged extends RegisterEvent {
  const RegisterPhoneNumberChanged({required this.phoneNumber});

  final String phoneNumber;

  @override
  List<Object> get props => [phoneNumber];
}

class RegisterPhoneNumberUnfocused extends RegisterEvent {}

/// Password
class RegisterPasswordChanged extends RegisterEvent {
  const RegisterPasswordChanged({required this.password});

  final String password;

  @override
  List<Object> get props => [password];
}

class RegisterPasswordUnfocused extends RegisterEvent {}

class RegisterShowHidePassword extends RegisterEvent {}

/// ConfirmPassword
class RegisterConfirmPasswordChanged extends RegisterEvent {
  const RegisterConfirmPasswordChanged({required this.confirmPassword});

  final String confirmPassword;

  @override
  List<Object> get props => [confirmPassword];
}

class RegisterConfirmPasswordUnfocused extends RegisterEvent {}

/// Submit
class RegisterFormSubmitted extends RegisterEvent {}

/// Navigation
class NavigateToSignInScreen extends RegisterEvent {}
