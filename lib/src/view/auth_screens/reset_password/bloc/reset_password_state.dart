part of 'reset_password_bloc.dart';

class ResetPasswordState extends Equatable {
  final Password password;
  final FormzStatus status;

  const ResetPasswordState({
    this.password = const Password.pure(),
    this.status = FormzStatus.pure,
  });

  ResetPasswordState copyWith({
    Password? password,
    FormzStatus? status,
  }) {
    return ResetPasswordState(
      password: password ?? this.password,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [password, status];
}
