part of 'register_bloc.dart';

class RegisterState extends Equatable {
  final Username username;
  final Email email;
  final Password password;
  final FormzStatus status;
  const RegisterState({
    this.username = const Username.pure(),
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.status = FormzStatus.pure,
});

  RegisterState copyWith({
    Username? username,
    Email? email,
    Password? password,
    FormzStatus? status,
  }) {
    return RegisterState(
      username: username?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [username, email, password, status];
}