part of 'home_page_bloc.dart';

abstract class HomePageState extends Equatable {
  const HomePageState();

  @override
  List<Object> get props => [];
}

class HomePageMain extends HomePageState {}

class HomePageMyCart extends HomePageState {}

class HomePageMyProfile extends HomePageState {}

class HomePageOrders extends HomePageState {}

class CurrentIndexChanged extends HomePageState {
  final int currentIndex;

  const CurrentIndexChanged({required this.currentIndex});

  @override
  String toString() => 'CurrentIndexChanged to $currentIndex';
}