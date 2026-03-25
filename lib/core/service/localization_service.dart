import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/constant_manager.dart';

class LocaleProvider extends ChangeNotifier {
  LocaleProvider() {
    loadLocale();
  }

  Locale _locale = Locale('ar');

  Locale get locale => _locale;

  void changeLocale(Locale locale) async {
    _locale = locale;
    AppSetting.languageCode = locale.languageCode;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.language, locale.languageCode);

    notifyListeners();
  }

  loadLocale() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String lang = prefs.getString(AppConstants.language) ?? 'ar';

    _locale = Locale(lang);
    AppSetting.languageCode = locale.languageCode;

    notifyListeners();
  }
}
