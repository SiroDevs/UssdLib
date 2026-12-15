// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Project imports:
import '../../../common/constants/pref_constants.dart';

@singleton
abstract class PrefsRepo {
  @factoryMethod
  factory PrefsRepo(SharedPreferences localStorage) = PrefsRepoImp;

  ThemeMode getThemeMode();

  Future<void> updateThemeMode(ThemeMode themeMode);

  double getFontScale();

  Future<void> updateFontScale(double scale);

  Future<void> clearAll();
}

class PrefsRepoImp implements PrefsRepo {
  final SharedPreferences sharedPrefs;

  PrefsRepoImp(this.sharedPrefs);

  @override
  Future<void> updateThemeMode(ThemeMode themeMode) async {
    await sharedPrefs.setString(PrefConstants.appThemeKey, themeMode.toString());
  }

  @override
  ThemeMode getThemeMode() {
    switch (sharedPrefs.getString(PrefConstants.appThemeKey)) {
      case 'ThemeMode.light':
        return ThemeMode.light;

      case 'ThemeMode.dark':
        return ThemeMode.dark;

      default:
        return ThemeMode.system;
    }
  }

  @override
  double getFontScale() => sharedPrefs.getDouble(PrefConstants.fontScaleKey) ?? 1.0;

  @override
  Future<void> updateFontScale(double scale) async {
    await sharedPrefs.setDouble(PrefConstants.fontScaleKey, scale);
  }

  @override
  Future<void> clearAll() async {
    await sharedPrefs.clear();
  }
}
