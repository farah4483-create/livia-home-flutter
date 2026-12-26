import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  bool get isDark => _themeMode == ThemeMode.dark;
  bool get isArabic => _locale.languageCode == 'ar';

  void changeTheme(bool isDark) {
    _themeMode = isDark
        ? ThemeMode.dark
        : ThemeMode.light;

    notifyListeners();
  }

  void initializeLocale(Locale locale) {
    _locale = locale;
  }

  Future<void> changeLanguage(
      BuildContext context,
      String languageCode,
      ) async {
    final newLocale = Locale(languageCode);

    await context.setLocale(newLocale);

    _locale = newLocale;

    notifyListeners();
  }
}