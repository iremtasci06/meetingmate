
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/View/home/homepage.dart';
import 'package:meetingmate/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RememberMe extends ChangeNotifier {
  bool _rememberMe = false;
  bool get rememberMe => _rememberMe;

  String? savedUsername;
  String? savedPassword;

  RememberMe() {
    loadRememberMe();
  }

  void toggleRememberMe(bool value) {
    _rememberMe = value;
    saveRememberMe();
    notifyListeners();
  }

  Future<void> loadRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    _rememberMe = prefs.getBool('rememberMe') ?? false;
    savedUsername = prefs.getString('username');
    savedPassword = prefs.getString('password');
    notifyListeners();
  }

  Future<void> saveRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('rememberMe', _rememberMe);
    if (_rememberMe) {
      if (savedUsername != null) await prefs.setString('username', savedUsername!);
      if (savedPassword != null) await prefs.setString('password', savedPassword!);
    } else {
      await prefs.remove('username');
      await prefs.remove('password');
    }
  }
}
