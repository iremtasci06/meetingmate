import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/view/giris/girissayfa.dart';
import 'package:Notlarim/viewmodels/userviewmodel/delete_user_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';


class Hesapsil extends StatefulWidget {
  const Hesapsil({super.key});

  @override
  State<Hesapsil> createState() => _HesapsilState();
}

class _HesapsilState extends State<Hesapsil> {
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Hesap Sil'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 40,),
            const Text(
              "Hesabınızı silmek için şifrenizi giriniz:",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Şifre",
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
              ),
            ),
            const SizedBox(height: 24),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
              onPressed: () async {
                setState(() {
                  _isLoading = true;
                });

                final user = FirebaseAuth.instance.currentUser;

                if (user != null) {
                  final userId = user.uid;

                  // Burada şifre doğrulama yapılmalı
                  // Firebase için reauthenticate gerekiyor:
                  try {
                    final cred = EmailAuthProvider.credential(
                      email: user.email!,
                      password: _passwordController.text.trim(),
                    );

                    await user.reauthenticateWithCredential(cred);

                    // Firebase hesabını sil
                    await user.delete();

                    // Bu noktada user null olabilir, bu yüzden DB silme işlemi güvenli
                    await context.read<DeleteViewModel>().deleteUser(userId);

                    if (!mounted) return; // Widget tree’den çıkarılmışsa geri dön

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Hata: ${e.toString()}")),
                      );
                    }
                  }
                } else {
                  print("Kullanıcı giriş yapmamış.");
                }
                if (mounted) {
                  setState(() {
                    _isLoading = false;
                  });
                }

              },
              icon: const Icon(Icons.delete,color: Colors.white,size: 20,),
              label: const Text("Hesabı Sil"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
