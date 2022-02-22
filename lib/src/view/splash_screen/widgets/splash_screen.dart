import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/splash_screen_bloc.dart';
import 'splash_screen_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: _buildBody(context),
      ),
    );
  }

  BlocProvider<SplashScreenBloc> _buildBody(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashScreenBloc(),
      child: BlocBuilder<SplashScreenBloc, SplashScreenState>(
        builder: (context, state) {
          if (state is Loaded) {
            SchedulerBinding.instance?.addPostFrameCallback((_) {
              Navigator.of(context).pushReplacementNamed('/register');
            });
          }
          return const SplashScreenWidget();
        },
      ),
    );
  }
}
