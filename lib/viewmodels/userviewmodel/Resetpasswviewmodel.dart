
import 'package:firebase_auth/firebase_auth.dart';

class ResetPasswordviewmodel {
  Future<String?> resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email:email);
      return "Şifre sıfırlama linki e-postanıza gönderildi.";

    }on FirebaseAuthException catch (e) {
      String message = "";
      if (e.code == "user-not-found") {
        message = "Bu email ile kayıtlı kullanıcı bulunamadı.";
      } else {
        message = "Bir hata oluştu: ${e.message}";
      }
     return message;
    }
  }
}
