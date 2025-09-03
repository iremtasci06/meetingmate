
import 'package:Notlarim/services/user_service.dart';
import 'package:flutter/cupertino.dart';

class LoginViewModel extends ChangeNotifier {
  final UserService _userService = UserService();

  Future<String?> loginUser({
    required String name,
    required String sifre,
    required bool rememberme,
  }) async {
    if (name.trim().isEmpty || sifre.trim().isEmpty) {
      return 'Lütfen boş alan bırakmayınız';
    }

    // Service'den dönen mesajı direkt ilet
    return await _userService.loginUser(name.trim(), sifre.trim(),rememberme);
  }
}
