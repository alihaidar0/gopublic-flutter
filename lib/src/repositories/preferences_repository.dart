import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';

class PreferencesRepository {
  static late SharedPreferences prefs;
  static const String themeKey = 'theme';
  static const String localeLanguageCodeKey = 'localeLanguageCode';
  static const String localeScriptCodeKey = 'localeLanguageCode';
  static const String localeCountryCodeKey = 'localeLanguageCode';

  static init() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveLocale(Locale locale) async {
    await prefs.setString(localeLanguageCodeKey, locale.languageCode);
    await prefs.setString(localeScriptCodeKey, locale.scriptCode ?? '');
    await prefs.setString(localeCountryCodeKey, locale.countryCode ?? '');
  }

  Future<Locale?> get locale async {
    final _localeLanguageCode = prefs.get(localeLanguageCodeKey);
    final _localeScriptCode = prefs.get(localeScriptCodeKey);
    final _localeCountryCode = prefs.get(localeCountryCodeKey);
    if (_localeCountryCode != null) {
      return Locale.fromSubtags(
        languageCode: _localeLanguageCode.toString(),
        scriptCode: _localeScriptCode.toString(),
        countryCode: _localeCountryCode.toString(),
      );
    } else {
      return null;
    }
  }
}
