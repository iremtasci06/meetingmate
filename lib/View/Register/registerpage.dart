import 'package:flutter/material.dart';
import 'package:meetingmate/utils/Buttons.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/View/Login/loginpage.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/models/users_model.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:meetingmate/viewmodels/userviewmodel/register_viewmodel.dart';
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
  }
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  //Widget ekranım
  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<RegisterViewModel>(context, listen: false);
    double widthscreen = MediaQuery.of(context).size.width;
    double heightscreen = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CustomAppBar(title: 'Welcome to Register Page'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: heightscreen/1.2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Hemen Şimdi Kaydol !',
                    style: TextStyle(fontSize: 20,color: AppColors.darkyellow),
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
                      onPressed: () async {
                        // Şifreler eşleşiyor mu kontrolü
                        if (_passwordController.text.trim() != _confirmPasswordController.text.trim()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Şifreler eşleşmiyor")),
                          );
                          return; // Kayıt işlemini iptal et
                        }

                        final newUser = Users(
                          email: _emailController.text.trim(),
                          name: _usernameController.text.trim(),
                          sifre: _passwordController.text.trim(),
                        );

                        final String? result = await userVM.addUser(newUser);

                        if (result != null) {
                          // Hata mesajı varsa Snackbar göster
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(result)),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => LoginScreen()),
                          );
                        }
                      },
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
                      color: AppColors.orange,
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
    final settings = context.watch<SettingsManager>();
    return TextField(
      cursorColor: Colors.black,
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
        prefixIcon: Icon(icon,color: Colors.grey.shade600,),
        filled: true,
        fillColor: Colors.grey.shade400,
      ),
      style: TextStyle(color: Colors.black),
    );
  }

  Widget passwordFieldOlustur({required String hint, required IconData icon,required TextEditingController controller}) {
    return Consumer<PasswordVisibilityProvider>(
      builder: (context, visibilityProvider, child) {
        return TextField(
          cursorColor: Colors.black,
          controller: controller,
          obscureText: visibilityProvider.isObscure,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
            prefixIcon: Icon(icon,color: Colors.grey.shade600,),
            suffixIcon: IconButton(
              icon: Icon(
                visibilityProvider.isObscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey.shade600,
              ),
              onPressed: () {
                visibilityProvider.toggleVisibility();
              },
            ),
            filled: true,
            fillColor: Colors.grey.shade400,
          ),
          style: TextStyle(color: Colors.black),
        );
      },
    );
  }
}
