
import 'package:flutter/cupertino.dart';
import 'package:meetingmate/models/users_model.dart';
import 'package:meetingmate/services/user_service.dart';

class UserViewModel extends ChangeNotifier{
  final UserService _userService = UserService();

  List<Users> users=[];

  void listenToUsers() {
    _userService.getUsers().listen((updatedUsers) {
      users = updatedUsers;
      notifyListeners();
    });
  }

  Future<String?> addUser(Users user) async{
    if(!user.name.isEmpty && !user.email.isEmpty && !user.sifre.isEmpty ) {
      await _userService.addUser(user);
    }else{
      return 'Tüm alanları doldurmalısınız';
    }
  }

  Future<void> deleteUser(String userId) async{
    await _userService.deleteUser(userId);
  }

  Future<String?> loginUser({required String name,required String sifre,}) async{
    if(!name.isEmpty && !sifre.isEmpty) {
      await _userService.loginUser(name, sifre);
    }else{
      return 'Lütfen boş alan bırakmayınız';
    }
  }

}