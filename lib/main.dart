import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:global_configuration/global_configuration.dart';

import 'my_app.dart';
import 'my_bloc_observer.dart';
import 'src/repositories/preferences_repository.dart';
import 'src/utils/custom_trace.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesRepository.init();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark, // this one for android
      statusBarBrightness: Brightness.dark // this one for iOS
      ));
  await GlobalConfiguration().loadFromAsset("configurations");
  print(CustomTrace(
      trace: StackTrace.current,
      message: "base_url: ${GlobalConfiguration().getValue('base_url')}"));
  print(CustomTrace(
    trace: StackTrace.current,
    message: "api_base_url: ${GlobalConfiguration().getValue('api_base_url')}",
  ));
  BlocOverrides.runZoned(() => runApp(const MyApp()),
      blocObserver: MyBlocObserver());
}
