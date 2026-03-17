import 'package:flutter_bloc/flutter_bloc.dart';

class SignInPasswordVisibilityBloc extends Bloc<bool, bool> {
  bool get initialState => false;

  SignInPasswordVisibilityBloc(bool initialState) : super(initialState) {
    on<bool>((event, emit) async {
      emit(!event);
    });
  }

  @override
  void onTransition(Transition<bool, bool> transition) {
    print(transition);
    super.onTransition(transition);
  }
}
