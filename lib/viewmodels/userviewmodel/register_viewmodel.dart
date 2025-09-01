import 'package:Notlarim/models/users_model.dart';
import 'package:Notlarim/services/user_service.dart';
import 'package:flutter/cupertino.dart';

class RegisterViewModel extends ChangeNotifier {
  final UserService _userService = UserService();

  final RegExp _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  Future<String?> addUser(Users user) async {
    if (user.name.trim().isEmpty ||
        user.email.trim().isEmpty ||
        user.sifre.trim().isEmpty) {
      return 'Tüm alanları doldurmalısınız';
    }

    if (!_emailRegex.hasMatch(user.email.trim())) {
      return 'Geçerli bir e-posta adresi giriniz';
    }

    return await _userService.addUser(user);
  }
}
