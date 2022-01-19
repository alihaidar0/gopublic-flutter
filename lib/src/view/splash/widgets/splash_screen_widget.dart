import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../generated/l10n.dart';
import '../splash.dart';

class SplashScreenWidget extends StatefulWidget {
  const SplashScreenWidget({Key? key}) : super(key: key);

  @override
  _SplashScreenWidgetState createState() => _SplashScreenWidgetState();
}

class _SplashScreenWidgetState extends State<SplashScreenWidget> {

  @override
  void initState() {
    final splashScreenBloc = BlocProvider.of<SplashScreenBloc>(context);
    super.initState();
    splashScreenBloc.add(NavigateToHomeScreenEvent());
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            S.of(context).hello,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 60,
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(
              top: 30,
              bottom: 30,
            ),
          ),
          // Here place a gif or a loader as I did.
          const CircularProgressIndicator(
            backgroundColor: Colors.white,
          ),
        ],
      ),
    );
  }
}