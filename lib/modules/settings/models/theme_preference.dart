import 'package:flutter/material.dart';

enum ThemePreference {
  light,
  dark,
  system;

  String toApi() => name.toUpperCase();

  static ThemePreference fromApi(String value) {
    return ThemePreference.values.firstWhere((theme) => theme.toApi() == value);
  }

  ThemeMode toThemeMode() {
    return switch (this) {
      ThemePreference.light => ThemeMode.light,
      ThemePreference.dark => ThemeMode.dark,
      ThemePreference.system => ThemeMode.system,
    };
  }
}
