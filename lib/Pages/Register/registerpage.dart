import 'package:flutter/material.dart';
import 'package:meetingmate/utils/Buttons.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/Pages/Login/loginpage.dart';
import 'package:meetingmate/all.providers.dart';
import 'package:meetingmate/models/users_model.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/user_viewmodel.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}


class _RegisterScreenState extends State<RegisterScreen> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<UserViewModel>(context, listen: false).listenToUsers();
  }



  void kayitOl() async {
    final userVM = Provider.of<UserViewModel>(context, listen: false);
    final email = _emailController.text.trim();
    final kullaniciAdi = _usernameController.text.trim();
    final sifre = _passwordController.text.trim();
    final confirmsifre = _confirmPasswordController.text.trim();

    if (sifre != confirmsifre) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Şifreler aynı olmalı.")),
      );
      return; // buraya return ekledik
    }

    final newUser = Users(
      email: email,
      name: kullaniciAdi,
      sifre: sifre,
    );

    final sonuc = await userVM.addUser(newUser);

    if (sonuc != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(sonuc)),
      );
      print(sonuc);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }


  //Widget ekranım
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
                  txtfieldOlustur('Email', Icons.mail, _emailController),
                  SizedBox(height: widthscreen / 11),
                  txtfieldOlustur('Kullanıcı Adı', Icons.person, _usernameController),
                  SizedBox(height: widthscreen / 11),
                  passwordFieldOlustur(
                    hint: 'Şifrenizi girin',
                    icon: Icons.lock,
                    controller: _passwordController,
                  ),
                  SizedBox(height: widthscreen / 11),
                  passwordFieldOlustur(
                    hint: 'Şifrenizi tekrar girin',
                    icon: Icons.lock,
                    controller: _confirmPasswordController,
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

  Widget passwordFieldOlustur({required String hint, required IconData icon,required TextEditingController controller}) {
    return Consumer<PasswordVisibilityProvider>(
      builder: (context, visibilityProvider, child) {
        return TextField(
          controller: controller,
          obscureText: visibilityProvider.isObscure,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
            prefixIcon: Icon(icon),
            suffixIcon: IconButton(
              icon: Icon(
                visibilityProvider.isObscure ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: () {
                visibilityProvider.toggleVisibility();
              },
            ),
            filled: true,
            fillColor: Colors.grey.shade400,
          ),
        );
      },
    );
  }
}
