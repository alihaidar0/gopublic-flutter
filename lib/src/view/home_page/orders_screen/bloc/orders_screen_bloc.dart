import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'orders_screen_event.dart';
part 'orders_screen_state.dart';

class OrdersScreenBloc extends Bloc<OrdersScreenEvent, OrdersScreenState> {
  OrdersScreenBloc() : super(OrdersScreenInitial()) {
    on<OrdersScreenEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
