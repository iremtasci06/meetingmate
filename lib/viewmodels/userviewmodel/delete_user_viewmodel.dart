import 'package:flutter/cupertino.dart';
import 'package:meetingmate/services/user_service.dart';

class DeleteViewModel extends ChangeNotifier{
  final UserService _userService = UserService();

  Future<void> deleteUser(String userId) async{
    await _userService.deleteUser(userId);
  }

}