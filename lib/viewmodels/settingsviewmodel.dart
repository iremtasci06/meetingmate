import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsManager extends ChangeNotifier {
  static final SettingsManager _instance = SettingsManager._internal();
  factory SettingsManager() => _instance;
  SettingsManager._internal();

  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  /// Uygulama açıldığında kaydedilmiş temayı yükle
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString('themeMode');

    if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    } else {
      _themeMode = ThemeMode.system; // fallback
    }
    notifyListeners();
  }

  /// Kullanıcı tema değiştirdiğinde
  Future<void> changeTheme(ThemeMode newMode) async {
    _themeMode = newMode;
    final prefs = await SharedPreferences.getInstance();

    if (newMode == ThemeMode.dark) {
      await prefs.setString('themeMode', 'dark');
    } else if (newMode == ThemeMode.light) {
      await prefs.setString('themeMode', 'light');
    } else {
      await prefs.setString('themeMode', 'system');
    }

    notifyListeners();
  }
}

