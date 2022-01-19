import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'src/view/view.dart';


class AppRouter {
  final _registerBloc = RegisterBloc();
  final _splashScreenBloc = SplashScreenBloc();

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _splashScreenBloc,
            child: const SplashScreen(),
          ),
        );
      case '/register':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _registerBloc,
            child: const RegisterScreen(),
          ),
        );
      default:
        return null;
    }
  }

  void dispose() {
    _registerBloc.close();
  }
}
