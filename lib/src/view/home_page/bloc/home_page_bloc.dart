import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_page_event.dart';
part 'home_page_state.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  int currentIndex = 0;

  HomePageBloc() : super(HomePageMain()) {
    on<PageTapped>(_onPageTapped);
  }

  @override
  void onTransition(Transition<HomePageEvent, HomePageState> transition) {
    print(transition);
    super.onTransition(transition);
  }

  FutureOr<void> _onPageTapped(
    PageTapped event,
    Emitter<HomePageState> emit,
  ) {
    currentIndex = event.index;
    if (currentIndex == 0) {
      emit(HomePageMain());
    }
    if (currentIndex == 1) {
      emit(HomePageMyCart());
    }
    if (currentIndex == 3) {
      emit(HomePageMyProfile());
    }
    if (currentIndex == 4) {
      emit(HomePageOrders());
    }
  }
}
