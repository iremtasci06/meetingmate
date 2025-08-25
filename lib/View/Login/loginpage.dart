import 'package:flutter/material.dart';
import 'package:meetingmate/View/Login/ResetPassword.dart';
import 'package:meetingmate/View/Login/rememberme.dart';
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
  void initState(){
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final rememberProvider = context.read<RememberMe>();
    if (rememberProvider.savedUsername != null) {
      _kullaniciAdiController.text = rememberProvider.savedUsername!;
    }
    if (rememberProvider.savedPassword != null) {
      _sifreController.text = rememberProvider.savedPassword!;
    }
  });
}

  @override
  void dispose() {
    _kullaniciAdiController.dispose();
    _sifreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userVM = Provider.of<LoginViewModel>(context,listen: false);
    double heightscreen = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(title: 'MeetingMate'),
      body: Stack(
        children: [
          // 📌 Arka plan resmi
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/loginimage2.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 📌 Alta doğru siyah opaklaşma efekti
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(1), // biraz daha yoğun siyah
                ],
              ),
            ),
          ),

          // 📌 İçerik
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height, // ekran boyuna göre hizalama
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      'Hoşgeldiniz',
                      style: TextStyle(
                        color: AppColors.darkyellow,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: MediaQuery.of(context).size.height * 0.05),

                    // Kullanıcı adı
                    txtfieldOlustur(
                      'Kullanıcı Adı giriniz',
                      Icons.person,
                      _kullaniciAdiController,
                    ),

                    const SizedBox(height: 20),

                    // Şifre
                    passwordFieldOlustur(
                      hint: 'Şifrenizi girin',
                      icon: Icons.lock,
                      controller: _sifreController,
                    ),

                    const SizedBox(height: 30),

                    // Giriş Butonu
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: RegisterButton(
                        onPressed: () async {
                          final String? result = await userVM.loginUser(
                            name: _kullaniciAdiController.text.trim(),
                            sifre: _sifreController.text.trim(),
                            rememberme: context.read<RememberMe>().rememberMe,
                          );

                          if (result != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(result)),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => AnasayfaPage()),
                            );
                            _kullaniciAdiController.clear();
                            _sifreController.clear();
                          }
                        },
                        text: "GİRİŞ",
                        backgroundColor: AppColors.orange,
                      ),
                    ),

                    // Beni hatırla & Şifremi unuttum
                    CheckboxListTile(
                      value: context.watch<RememberMe>().rememberMe,
                      onChanged: (value) =>
                          context.read<RememberMe>().toggleRememberMe(value!),
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Beni Hatırla"),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ForgotPasswordPage(),
                                ),
                              );
                            },
                            child: const Text(
                              "Şifremi unuttum?",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Kayıt Ol bölümü
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Hesabın yok mu?",
                          style: TextStyle(color: Colors.grey),
                        ),
                        CustomTextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RegisterScreen(),
                              ),
                            );
                          },
                          text: " Kayıt Ol",
                          textStyle: AppFonts.Firstfont(
                            color: AppColors.orange,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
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
  Widget txtfieldOlustur(String hint, IconData icon, TextEditingController controller, {bool obscureText = false}) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0),borderSide: BorderSide(color: Colors.white,width: 2)),
        prefixIcon: Icon(icon,),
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
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0),borderSide: BorderSide(color: Colors.white,width: 2)),
            prefixIcon: Icon(icon),
            suffixIcon: IconButton(
              icon: Icon(visibilityProvider.isObscure ? Icons.visibility_off : Icons.visibility,),
              onPressed: () {
                visibilityProvider.toggleVisibility();
              },
            ),
          ),
        );
      },
    );
  }
}
