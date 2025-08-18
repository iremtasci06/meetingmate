import 'package:flutter/material.dart';
import 'package:meetingmate/View/home/homepage.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/Buttons.dart';
import 'package:meetingmate/View/Register/registerpage.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _kullaniciAdiController = TextEditingController();
  final TextEditingController _sifreController = TextEditingController();
  @override
  void dispose() {
    _kullaniciAdiController.dispose();
    _sifreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<LoginViewModel>(context,listen: false);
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
                        onPressed: () async {
                          final String? result = await userVM.loginUser(
                            name: _kullaniciAdiController.text.trim(),
                            sifre: _sifreController.text.trim(),
                          );

                          if (result != null) {
                            // Hata mesajı varsa Snackbar göster
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(result)),
                            );
                          }else{
                            Navigator.push(context, MaterialPageRoute(builder: (_)=>AnasayfaPage()));
                            _kullaniciAdiController.clear();
                            _sifreController.clear();
                          }
                        },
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
