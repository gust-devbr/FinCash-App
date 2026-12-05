import 'package:flutter/material.dart';

import 'package:fincash/modules/settings/models/theme_preference.dart';

class ThemeController extends ChangeNotifier {
  ThemeController._();

  static final ThemeController instace = ThemeController._();

  ThemePreference _themePreference = ThemePreference.system;

  ThemePreference get themePreference => _themePreference;

  ThemeMode get themeMode => _themePreference.toThemeMode();

  bool get isDarkTheme => _themePreference == ThemePreference.dark;

  void setTheme(ThemePreference theme) {
    if (_themePreference == theme) return;

    _themePreference = theme;
    notifyListeners();
  }
}
