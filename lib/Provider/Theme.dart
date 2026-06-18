import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {

  /// THEME MODE

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  /// CHECKERS

  bool get isDark => _themeMode == ThemeMode.dark;

  bool get isLight => _themeMode == ThemeMode.light;

  bool get isSystem => _themeMode == ThemeMode.system;

  ThemeProvider() {
    loadTheme();
  }

  /// LOAD SAVED THEME

  Future<void> loadTheme() async {

    final prefs =
    await SharedPreferences.getInstance();

    final savedTheme =
        prefs.getString("themeMode") ?? "system";

    switch(savedTheme){

      case "light":

        _themeMode = ThemeMode.light;
        break;

      case "dark":

        _themeMode = ThemeMode.dark;
        break;

      default:

        _themeMode = ThemeMode.system;
    }

    notifyListeners();
  }

  /// CHANGE THEME MODE

  Future<void> setTheme(ThemeMode mode) async {

    _themeMode = mode;

    notifyListeners();

    final prefs =
    await SharedPreferences.getInstance();

    String value = "system";

    if(mode == ThemeMode.light){

      value = "light";

    } else if(mode == ThemeMode.dark){

      value = "dark";
    }

    await prefs.setString(
      "themeMode",
      value,
    );
  }

  /// QUICK TOGGLE

  Future<void> toggleTheme() async {

    if(_themeMode == ThemeMode.dark){

      await setTheme(ThemeMode.light);

    } else {

      await setTheme(ThemeMode.dark);
    }
  }
}