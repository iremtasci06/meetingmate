import 'package:firebase_auth/firebase_auth.dart';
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
  void dispose() {
    // Boş bırak veya dispose çağırma
  }



  }

  class SifreYenile extends ChangeNotifier{
    double strengthOf(String v) {
      if (v.isEmpty) return 0;
      int score = 0;
      if (v.length >= 8) score++;
      if (RegExp(r'[A-Z]').hasMatch(v)) score++;
      if (RegExp(r'[a-z]').hasMatch(v)) score++;
      if (RegExp(r'\d').hasMatch(v)) score++;
      if (RegExp(r'[!@#\$%\^&\*\-_\.\,\?\~]').hasMatch(v)) score++;
      return (score / 5).clamp(0, 1).toDouble();
    }

    String strengthLabel(double s) {
      if (s < 0.34) return 'Zayıf';
      if (s < 0.67) return 'Orta';
      return 'Güçlü';
    }
    final auth = FirebaseAuth.instance;

    Future<String?> Function(String currentPassword, String newPassword)? onSubmit;

    // Firebase şifre değiştirme fonksiyonu
    Future<String?> changePassword(String currentPassword, String newPassword) async {
      try {
        final user = auth.currentUser;
        if (user == null) return "Kullanıcı giriş yapmamış";

        // Mevcut şifre ile tekrar giriş yap (re-authenticate)
        final cred = EmailAuthProvider.credential(
          email: user.email!,
          password: currentPassword,
        );
        await user.reauthenticateWithCredential(cred);

        // Şifreyi değiştir
        await user.updatePassword(newPassword);
        return null; // başarı
      } on FirebaseAuthException catch (e) {
        return e.message; // hata mesajı döner
      } catch (e) {
        return "Bilinmeyen bir hata oluştu";
      }
    }

    // Şifre kaydetme işlemi
    Future<void> handleSave(
        BuildContext context, GlobalKey<FormState> formKey,
        {required String currentPassword, required String newPassword}) async {
      FocusScope.of(context).unfocus();

      if (!formKey.currentState!.validate()) return;

      // Eğer onSubmit atanmadıysa default olarak Firebase fonksiyonunu kullan
      final backend = onSubmit ?? changePassword;

      final result = await backend(currentPassword, newPassword);
      if (result == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Şifre başarıyla değiştirildi!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result)),
        );
      }
    }
  }
