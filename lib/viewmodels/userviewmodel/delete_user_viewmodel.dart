import 'package:Notlarim/services/user_service.dart';
import 'package:flutter/cupertino.dart';

class DeleteViewModel extends ChangeNotifier{
  final UserService _userService = UserService();

  Future<void> deleteUser(String userId) async{
    await _userService.deleteUser(userId);
  }
}