import 'package:flutter/material.dart';
import 'package:meetingmate/View/Login/ResetPassword.dart';
import 'package:meetingmate/View/Login/rememberme.dart';
import 'package:meetingmate/View/home/homepage.dart';
import 'package:meetingmate/View/Register/registerpage.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/Buttons.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final rememberProvider = context.read<RememberMe>();
      if (rememberProvider.savedUsername != null) {
        _usernameController.text = rememberProvider.savedUsername!;
      }
      if (rememberProvider.savedPassword != null) {
        _passwordController.text = rememberProvider.savedPassword!;
      }
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<LoginViewModel>(context, listen: false);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(title: 'MeetingMate'),
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: screenHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'HOŞGELDİNİZ !',
                      style: AppFonts.Firstfont(
                        color: AppColors.mor2,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.1),

                    // Kullanıcı Adı
                    _buildTextField(
                      controller: _usernameController,
                      hint: 'Kullanıcı Adı giriniz',
                      icon: Icons.person,
                    ),
                    const SizedBox(height: 20),

                    // Şifre
                    _buildPasswordField(controller: _passwordController),
                    const SizedBox(height: 30),

                    // Giriş Butonu
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () async {
                          final result = await userVM.loginUser(
                            name: _usernameController.text.trim(),
                            sifre: _passwordController.text.trim(),
                            rememberme:
                            context.read<RememberMe>().rememberMe,
                          );

                          if (result != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(result)),
                            );
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AnasayfaPage(),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'GİRİŞ',
                          style: TextStyle(
                              color: AppColors.secondwhite, fontSize: 20),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Beni hatırla & Şifremi unuttum
                    _buildRememberMeAndForgotPassword(),

                    SizedBox(height: screenHeight * 0.05),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Hesabın yok mu?",
                          style: TextStyle(color: Colors.grey),
                        ),
                        CustomTextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const RegisterScreen()),
                          ),
                          text: " Kayıt Ol",
                          textStyle: AppFonts.Firstfont(
                            color: AppColors.mor2,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      {required TextEditingController controller,
        required String hint,
        required IconData icon}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  Widget _buildPasswordField({required TextEditingController controller}) {
    return Consumer<PasswordVisibilityProvider>(
      builder: (context, visibilityProvider, child) {
        return TextField(
          controller: controller,
          obscureText: visibilityProvider.isObscure,
          decoration: InputDecoration(
            hintText: 'Şifrenizi girin',
            prefixIcon: const Icon(Icons.lock),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            suffixIcon: IconButton(
              icon: Icon(visibilityProvider.isObscure
                  ? Icons.visibility_off
                  : Icons.visibility),
              onPressed: visibilityProvider.toggleVisibility,
            ),
          ),
        );
      },
    );
  }

  Widget _buildRememberMeAndForgotPassword() {
    return CheckboxListTile(
      value: context.watch<RememberMe>().rememberMe,
      onChanged: (value) =>
          context.read<RememberMe>().toggleRememberMe(value!),
      controlAffinity: ListTileControlAffinity.leading,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Beni Hatırla"),
          TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
            ),
            child: const Text(
              "Şifremi unuttum?",
              style: TextStyle(color: AppColors.mor1),
            ),
          ),
        ],
      ),
    );
  }
}
