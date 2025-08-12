import 'package:flutter/foundation.dart';

class SettingsManager extends ChangeNotifier {
  static final SettingsManager _instance = SettingsManager._internal();
  String _theme = 'light';
  SettingsManager._internal();
  factory SettingsManager()=> _instance;
  String get theme => _theme;
  void changeTheme(String newTheme){
    _theme = newTheme;
    notifyListeners();
  }
}