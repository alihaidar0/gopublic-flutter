import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'generated/l10n.dart';
import 'app_router.dart';

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _router = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Go Public App',
        debugShowCheckedModeBanner: false,
        onGenerateRoute: _router.onGenerateRoute,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        locale: const Locale("ar", ""),
        theme: ThemeData(
          fontFamily: 'ProductSans',
          primaryColor: Colors.white,
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
              elevation: 0, foregroundColor: Colors.white),
          brightness: Brightness.light,
          colorScheme:
              ColorScheme.fromSwatch().copyWith(secondary: Colors.white),
          dividerColor: Colors.white,
          focusColor: Colors.white,
          hintColor: Colors.white,
          textTheme: const TextTheme(
            headline5:
                TextStyle(fontSize: 22.0, color: Colors.white, height: 1.3),
            headline4: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.3),
            headline3: TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.3),
            headline2: TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.4),
            headline1: TextStyle(
                fontSize: 26.0,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                height: 1.4),
            subtitle1: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                height: 1.2),
            headline6: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.3),
            bodyText2: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                height: 1.2),
            bodyText1: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                height: 1.3),
            caption: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                height: 1.2),
          ),
        ));
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }
}
