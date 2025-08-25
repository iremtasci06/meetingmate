import 'package:flutter/material.dart';
import 'package:meetingmate/utils/Buttons.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/View/Login/loginpage.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/userviewmodel/register_viewmodel.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/fonts.dart';
import 'package:meetingmate/models/users_model.dart';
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
  final TextEditingController _confirmPasswordController =
  TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<RegisterViewModel>(context, listen: false);
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: CustomAppBar(title: 'Kayıt Ol'),
      body: Stack(
        children: [
          // İstersen buraya gradient veya CustomPaint ekleyebilirsin
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: screenHeight * 0.9),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hemen Şimdi Kaydol!',
                      style: AppFonts.Firstfont(
                        color: AppColors.mor1,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.05),

                    _buildTextField(
                        controller: _emailController,
                        hint: 'Email',
                        icon: Icons.mail),
                    SizedBox(height: screenHeight * 0.03),

                    _buildTextField(
                        controller: _usernameController,
                        hint: 'Kullanıcı Adı',
                        icon: Icons.person),
                    SizedBox(height: screenHeight * 0.03),

                    _buildPasswordField(
                        controller: _passwordController, hint: 'Şifrenizi girin'),
                    SizedBox(height: screenHeight * 0.03),

                    _buildPasswordField(
                        controller: _confirmPasswordController,
                        hint: 'Şifrenizi tekrar girin'),
                    SizedBox(height: screenHeight * 0.04),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: RegisterButton(
                        text: "Kayıt Ol",
                        backgroundColor: AppColors.orange,
                        onPressed: () async {
                          if (_passwordController.text.trim() !=
                              _confirmPasswordController.text.trim()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Şifreler eşleşmiyor")),
                            );
                            return;
                          }

                          final newUser = Users(
                            email: _emailController.text.trim(),
                            name: _usernameController.text.trim(),
                            sifre: _passwordController.text.trim(),
                          );

                          final result = await userVM.addUser(newUser);

                          if (result != null) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(result)));
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const LoginScreen()),
                            );
                          }
                        },
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.03),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Zaten hesabın var mı?',
                          style: TextStyle(color: Colors.grey),
                        ),
                        CustomTextButton(
                          onPressed: () => Navigator.pop(context),
                          text: " Giriş Yap",
                          textStyle: AppFonts.Firstfont(
                              color: AppColors.orange,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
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

  Widget _buildPasswordField(
      {required TextEditingController controller, required String hint}) {
    return Consumer<PasswordVisibilityProvider>(
      builder: (context, visibilityProvider, child) {
        return TextField(
          controller: controller,
          obscureText: visibilityProvider.isObscure,
          decoration: InputDecoration(
            hintText: hint,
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
}
