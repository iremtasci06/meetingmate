import 'package:flutter/material.dart';
import 'package:meetingmate/Details/Buttons.dart';
import 'package:meetingmate/Details/appBar.dart';
import 'package:meetingmate/Pages/LoginPage.dart';
import 'package:meetingmate/services/auth_service.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final _authService = AuthService();

  Widget txtfieldOlustur(String hint, IconData icon, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.grey.shade400,
      ),
    );
  }

  Widget passwordFieldOlustur({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
  }) {
    bool _obscureText = true;

    return StatefulBuilder(
      builder: (context, setState) {
        return TextField(
          controller: controller,
          obscureText: _obscureText,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
            prefixIcon: Icon(icon),
            suffixIcon: IconButton(
              icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            ),
            filled: true,
            fillColor: Colors.grey.shade400,
          ),
        );
      },
    );
  }

  void kayitOl() async {
    final email = emailController.text.trim();
    final kullaniciAdi = usernameController.text.trim();
    final sifre = passwordController.text.trim();
    final confirmsifre = confirmPasswordController.text.trim();
    if (email.isEmpty || kullaniciAdi.isEmpty || sifre.isEmpty ) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Lütfen tüm alanları doldurunuz.")),
      );
      return;
    }

    if(sifre != confirmsifre) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("aynı şifre olmalı")),
      );
    }
    final sonuc = await _authService.registerUser(
      email: email,
      sifre: sifre,
      kullaniciAdi: kullaniciAdi,
    );

    if (sonuc != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(sonuc)
          ),);
        print(sonuc);
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => LoginScreen()));
    }
  }


  @override
  Widget build(BuildContext context) {
    double widthscreen = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Welcome to Register Page'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 700),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Hemen Şimdi Kaydol !',
                    style: TextStyle(color: AppColors.secondwhite, fontSize: 20),
                  ),
                  SizedBox(height: widthscreen / 11),
                  txtfieldOlustur('Email', Icons.mail, emailController),
                  SizedBox(height: widthscreen / 11),
                  txtfieldOlustur('Kullanıcı Adı', Icons.person, usernameController),
                  SizedBox(height: widthscreen / 11),
                  passwordFieldOlustur(
                    hint: 'Şifrenizi girin',
                    icon: Icons.lock,
                    controller: passwordController,
                  ),
                  SizedBox(height: widthscreen / 11),
                  passwordFieldOlustur(
                    hint: 'Şifrenizi tekrar girin',
                    icon: Icons.lock,
                    controller: confirmPasswordController,
                  ),
                  SizedBox(height: widthscreen / 11),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: RegisterButton(
                      onPressed: kayitOl,
                      text: "Kayıt Ol",
                      backgroundColor: AppColors.orange,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    text: "Zaten hesabın var mı? Giriş Yap",
                    textStyle: AppFonts.Firstfont(
                      color: AppColors.secondwhite,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
