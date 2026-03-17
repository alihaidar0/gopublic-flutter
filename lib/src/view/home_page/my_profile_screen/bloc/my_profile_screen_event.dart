part of 'my_profile_screen_bloc.dart';

abstract class MyProfileScreenEvent extends Equatable {
  const MyProfileScreenEvent();

  @override
  List<Object?> get props => [];
}

/// Name
class MyProfileNameChanged extends MyProfileScreenEvent {
  const MyProfileNameChanged({required this.name});

  final String name;

  @override
  List<Object> get props => [name];
}

/// Email
class MyProfileEmailChanged extends MyProfileScreenEvent {
  const MyProfileEmailChanged({required this.email});

  final String email;

  @override
  List<Object> get props => [email];
}

/// Phone Number
class MyProfilePhoneNumberChanged extends MyProfileScreenEvent {
  const MyProfilePhoneNumberChanged({required this.phoneNumber});

  final String phoneNumber;

  @override
  List<Object> get props => [phoneNumber];
}
