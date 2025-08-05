import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/Details/appBar.dart';
import 'package:meetingmate/Details/Buttons.dart';
import 'package:meetingmate/Pages/Anasayfa.dart';
import 'package:meetingmate/Pages/Register.dart';
import 'package:meetingmate/services/auth_service.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  final TextEditingController _kullaniciAdiController = TextEditingController();
  final TextEditingController _sifreController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _kullaniciAdiController.dispose();
    _sifreController.dispose();
    super.dispose();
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

  Widget passwordFieldOlustur(String hint, IconData icon, TextEditingController controller) {
    return StatefulBuilder(
      builder: (context, setState) {
        return TextField(
          controller: controller,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
            prefixIcon: Icon(icon),
            suffixIcon: IconButton(
              icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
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

  void _login() async {
    final kullaniciAdi = _kullaniciAdiController.text.trim();
    final sifre = _sifreController.text.trim();

    if (kullaniciAdi.isEmpty || sifre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lütfen boş alan bırakmayınız.")),
      );
      return;
    }

    final sonuc = await _authService.loginWithUsername(
      kullaniciAdi: kullaniciAdi,
      sifre: sifre,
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
                    passwordFieldOlustur('Şifrenizi girin', Icons.lock, _sifreController),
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
}
