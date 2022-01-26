import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'src/view/view.dart';

class AppRouter {
  ///splash_screen
  final _splashScreenBloc = SplashScreenBloc();

  ///auth

  final _registerBloc = RegisterBloc();
  final _signInBloc = SignInBloc();
  final _verificationBloc = VerificationBloc();
  final _forgetPasswordBloc = ForgetPasswordBloc();
  final _resetPasswordBloc = ResetPasswordBloc();

  /// homePage
  final _homePageBloc = HomePageBloc();

  /// settingsScreen
  final _settingsScreenBloc = SettingsBloc();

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
      case '/signIn':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _signInBloc,
            child: const SignInScreen(),
          ),
        );
      case '/verification':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _verificationBloc,
            child: const VerificationScreen(),
          ),
        );
      case '/forgetPassword':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _forgetPasswordBloc,
            child: const ForgetPasswordScreen(),
          ),
        );
      case '/resetPassword':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _resetPasswordBloc,
            child: const ResetPasswordScreen(),
          ),
        );
      case '/homePage':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _homePageBloc,
            child: HomePage(),
          ),
        );
      case '/notificationsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _homePageBloc,
            child: const NotificationsScreen(),
          ),
        );
      case '/settingsScreen':
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: _settingsScreenBloc,
            child: const SettingsScreen(),
          ),
        );
      case '/aboutUsScreen':
        return MaterialPageRoute(
          builder: (_) => const AboutUsScreen(),
        );
      case '/usagePolicyScreen':
        return MaterialPageRoute(
          builder: (_) => const UsagePolicyScreen(),
        );
      default:
        return null;
    }
  }

  void dispose() {
    _splashScreenBloc.close();
    _registerBloc.close();
    _signInBloc.close();
    _verificationBloc.close();
    _forgetPasswordBloc.close();
    _resetPasswordBloc.close();
    _settingsScreenBloc.close();
  }
}
