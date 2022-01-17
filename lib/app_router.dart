import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'view/view.dart';

class AppRouter {
  final _accountBloc = AccountBloc();
  final _splashScreenBloc = SplashScreenBloc();

  Route? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _splashScreenBloc,
            child: SplashScreen(),
          ),
        );
      case '/register':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _accountBloc,
            child: const RegisterScreen(),
          ),
        );
      default:
        return null;
    }
  }

  void dispose() {
    _accountBloc.close();
  }
}
