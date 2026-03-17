part of 'sign_in_bloc.dart';

class SignInState extends Equatable {
  final PhoneNumber phoneNumber;
  final Password password;
  final FormzStatus status;

  const SignInState({
    this.phoneNumber = const PhoneNumber.pure(),
    this.password = const Password.pure(),
    this.status = FormzStatus.pure,
  });

  SignInState copyWith({
    PhoneNumber? phoneNumber,
    Password? password,
    FormzStatus? status,
  }) {
    return SignInState(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      password: password ?? this.password,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [phoneNumber, password, status];
}
