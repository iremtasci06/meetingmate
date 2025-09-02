import 'package:Notlarim/View/giris/sifreyi_sifirla.dart';
import 'package:Notlarim/View/kayit/kayit_sayfasi.dart';
import 'package:Notlarim/View/anasayfa/anasayfa.dart';
import 'package:Notlarim/utils/Buttons.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/utils/fonts.dart';
import 'package:Notlarim/view/giris/benihatirla.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:Notlarim/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';
import 'dart:io';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _showNew = false;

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
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: CustomAppBar(title: 'Akıllı Defter'),
      resizeToAvoidBottomInset: true,
      body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: screenHeight/7),
              child: Form(
                child: ListView(children: [
                  SizedBox(height: screenHeight/5,),
                  Text('HOŞGELDİNİZ !',
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                        color:AppColors.darkyellow
                    ),textAlign: TextAlign.center,),
                  SizedBox(height: 30,),
                  TextFormField(
                    decoration: _decoration('Kullanıcı Adı',prefixIcon: Icons.person),
                    controller: _usernameController,
                  ),
                  SizedBox(height: 30,),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: !_showNew,
                    decoration: _decoration(
                      'Şifre',
                      prefixIcon: Icons.lock,
                      obscure: true,
                      shown: !_showNew,
                      onToggle: () => setState(() => _showNew = !_showNew),
                    ),
                  ),
                  SizedBox(height: 30,),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {
                        final rememberProvider = context.read<RememberMe>();

                        final result = await userVM.loginUser(
                          name: _usernameController.text.trim(),
                          sifre: _passwordController.text.trim(),
                          rememberme: rememberProvider.rememberMe,
                        );

                        if (result != null) {
                          EasyLoading.showToast(result);
                        } else {
                          // ✅ rememberMe aktifse kullanıcı bilgilerini kaydet
                          if (rememberProvider.rememberMe) {
                            rememberProvider.savedUsername = _usernameController.text.trim();
                            rememberProvider.savedPassword = _passwordController.text.trim();
                            await rememberProvider.saveRememberMe();
                          }

                          EasyLoading.show(status: 'Giriş yapılıyor...');
                          Future.delayed(const Duration(seconds: 2), () {
                            EasyLoading.dismiss();
                            Navigator.pushReplacement(
                              context,
                              Platform.isIOS
                                  ? CupertinoPageRoute(builder: (_) => const AnasayfaPage())
                                  :MaterialPageRoute(builder: (_) => const AnasayfaPage()),

                            );
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? AppColors.mor2 : AppColors.darkyellow,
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
                  const SizedBox(height: 30),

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
                          Platform.isIOS
                              ?CupertinoPageRoute(builder: (_) => const RegisterScreen())
                              : MaterialPageRoute(builder: (_) => const RegisterScreen()),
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
                ],),
              ),
            ),
          ),
        ),
      ),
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
              style: TextStyle(color: AppColors.mor2),
            ),
          ),
        ],
      ),
    );
  }
  InputDecoration _decoration(String label,
      {bool obscure = false,
        VoidCallback? onToggle,
        bool shown = false,
        IconData? prefixIcon, // artık opsiyonel
        Widget? suffixIcon,   // artık opsiyonel
      }) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Theme.of(context).dividerColor),
      ),
      prefixIcon: Icon(prefixIcon),
      suffixIcon: suffixIcon ??
          (obscure
              ? IconButton(
            icon: Icon(shown ? Icons.visibility_off : Icons.visibility),
            onPressed: onToggle,
            tooltip: shown ? 'Gizle' : 'Göster',
          )
              : null),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
