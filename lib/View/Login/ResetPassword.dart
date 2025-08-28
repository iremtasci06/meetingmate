import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/infocard.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:meetingmate/viewmodels/userviewmodel/Resetpasswviewmodel.dart';
import 'package:provider/provider.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController emailController = TextEditingController();
  ResetPasswordviewmodel resetPasswordviewmodel = ResetPasswordviewmodel();

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: CustomAppBar(title: 'Şifremi Unuttum'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),
            // 🔹 İkon
            Icon(Icons.lock_reset, size: 80, color: isDark? AppColors.mor1 : AppColors.darkyellow),
            const SizedBox(height: 20),

            // 🔹 Başlık
            Text(
              "Şifreni mi unuttun?",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark? AppColors.mor1 : AppColors.darkyellow,
              ),
            ),
            const SizedBox(height: 10),

            // 🔹 Açıklama kutusu
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "E-posta adresini gir, sana şifre sıfırlama linkini hemen gönderelim.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, color:isDark ? Colors.grey[300]: Colors.grey[600]),
              ),
            ),

            const SizedBox(height: 40),

            // 🔹 Input alanı kart içinde
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: TextField(
                  controller: emailController,
                  decoration:  InputDecoration(
                    labelText: "E-posta adresiniz",
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.email_outlined,color:AppColors.darkyellow),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Modern buton
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                ),
                onPressed: () async {
                  final message = await resetPasswordviewmodel
                      .resetPassword(emailController.text.trim());
                  EasyLoading.showToast(message ?? "Bilinmeyen Hata",toastPosition: EasyLoadingToastPosition.bottom);
                },
                icon: Icon(Icons.send,color:isDark ? AppColors.mor1 : AppColors.darkyellow ,size: 20,),
                label: Text("Sıfırlama Linki Gönder",
                  style: TextStyle(fontSize: 16,
                  color: isDark ? AppColors.mor1 : AppColors.darkyellow),),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
