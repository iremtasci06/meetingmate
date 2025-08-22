import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/viewmodels/userviewmodel/Resetpasswviewmodel.dart';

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
    return Scaffold(
      appBar: AppBar(title: const Text("Şifremi Unuttum")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "E-posta adresiniz",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final message = await resetPasswordviewmodel
                    .resetPassword(emailController.text.trim());

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message ?? "Bilinmeyen hata")),
                );
              },
              child: const Text("Şifre Sıfırlama Linki Gönder"),
            ),
          ],
        ),
      ),
    );
  }
}
