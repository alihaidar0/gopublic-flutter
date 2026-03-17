part of 'my_profile_screen_bloc.dart';

class MyProfileScreenState extends Equatable {
  final Name name;
  final Email email;
  final PhoneNumber phoneNumber;
  final FormzStatus status;

  const MyProfileScreenState({
    this.name = const Name.pure(),
    this.email = const Email.pure(),
    this.phoneNumber = const PhoneNumber.pure(),
    this.status = FormzStatus.pure,
  });

  MyProfileScreenState copyWith({
    Name? name,
    Email? email,
    PhoneNumber? phoneNumber,
    FormzStatus? status,
  }) {
    return MyProfileScreenState(
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [name, email, phoneNumber, status];
}
