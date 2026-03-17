part of 'reset_password_bloc.dart';

abstract class ResetPasswordEvent extends Equatable {
  const ResetPasswordEvent();

  @override
  List<Object?> get props => [];
}

class ResetPasswordChanged extends ResetPasswordEvent {
  const ResetPasswordChanged({required this.password});

  final String password;

  @override
  List<Object> get props => [password];
}
