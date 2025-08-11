import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/Buttons.dart';
import 'package:meetingmate/Pages/home/homepage.dart';
import 'package:meetingmate/Pages/Register/registerpage.dart';
import 'package:meetingmate/all.providers.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/user_viewmodel.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _kullaniciAdiController = TextEditingController();
  final TextEditingController _sifreController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _kullaniciAdiController.dispose();
    _sifreController.dispose();
    super.dispose();
  }

  void _login() async {
    final userVM = Provider.of<UserViewModel>(context, listen: false);

    final String? sonuc = await userVM.loginUser (
      name: _kullaniciAdiController.text.trim(),
      sifre: _sifreController.text.trim(),
    );

    if (sonuc != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(sonuc)),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AnasayfaPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double widthscreen = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppBar(title: 'Welcome to MeetingMate'),
      body: Padding(
        padding: const EdgeInsets.only(top: 56.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 600),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Bilgilerinizi Girin',
                      style: TextStyle(color: AppColors.secondwhite, fontSize: 20),
                    ),
                    SizedBox(height: widthscreen / 11),
                    CircleAvatar(
                      backgroundImage: const AssetImage('assets/images/meeting.JPG'),
                      radius: 75,
                    ),
                    SizedBox(height: widthscreen / 11),
                    txtfieldOlustur('Kullanıcı Adı giriniz', Icons.person, _kullaniciAdiController),
                    SizedBox(height: widthscreen / 11),
                    passwordFieldOlustur(
                      hint: 'Şifrenizi girin',
                      icon: Icons.lock,
                      controller: _sifreController,
                    ),
                    SizedBox(height: widthscreen / 11),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: RegisterButton(
                        onPressed: _login,
                        text: "GİRİŞ",
                        backgroundColor: AppColors.orange,
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                      },
                      text: "Hesabın yok mu? Kayıt Ol",
                      textStyle: AppFonts.Firstfont(
                        color: AppColors.secondwhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  Widget txtfieldOlustur(String hint, IconData icon, TextEditingController controller, {bool obscureText = false}) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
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
