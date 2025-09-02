import 'dart:io';

import 'package:Notlarim/models/users_model.dart';
import 'package:Notlarim/utils/Buttons.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/utils/fonts.dart';
import 'package:Notlarim/view/giris/girissayfa.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:Notlarim/viewmodels/userviewmodel/register_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _showNew = false;
  bool _showConfirm = false;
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
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    final userVM = Provider.of<RegisterViewModel>(context, listen: false);
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(title: 'Kayıt Ol'),
      body:SafeArea(
        child:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: screenHeight),
              child: Form(
                key: _formKey,
                child: ListView(
                children: [
                  SizedBox(height: screenHeight/7,),
                  Text('Hemen şimdi kayıt olun!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color:  AppColors.darkyellow,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20,),
                  TextFormField(decoration: _decoration('Email',prefixIcon: Icons.mail), controller: _emailController,),
                  SizedBox(height: 20,),
                  TextFormField(
                    decoration: _decoration('Kullanıcı Adı',prefixIcon: Icons.person),
                    controller: _usernameController,
                  ),
                  SizedBox(height: 20,),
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
                  SizedBox(height: 20,),
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: !_showConfirm,
                    decoration: _decoration(
                      'Şifre (Tekrar)',
                      prefixIcon: Icons.lock_reset,
                      obscure: true,
                      shown: !_showConfirm,
                      onToggle: () => setState(() => _showConfirm = !_showConfirm),
                    ),
                  ),
                  SizedBox(height: 30,),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: RegisterButton(
                      text: "Kayıt Ol",
                      textStyle: TextStyle(fontSize: 20),
                      backgroundColor: isDark ? AppColors.mor2 : AppColors.darkyellow,
                      onPressed: () async {
                        if (_passwordController.text.trim() !=
                            _confirmPasswordController.text.trim()) {
                          EasyLoading.showToast('Şifreler eşleşmiyor',toastPosition: EasyLoadingToastPosition.bottom,);
                          return;
                        }

                        final newUser = Users(
                          email: _emailController.text.trim(),
                          name: _usernameController.text.trim(),
                          sifre: _passwordController.text.trim(),
                        );

                        final result = await userVM.addUser(newUser);

                        if (result != null) {
                          EasyLoading.showToast(result,toastPosition: EasyLoadingToastPosition.bottom,);
                          /*ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text(result)));*/
                        } else {
                          Navigator.pushReplacement(
                            context,
                            Platform.isIOS
                                ?CupertinoPageRoute(builder: (_) => const LoginScreen())
                                :MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                          EasyLoading.showSuccess('Kayıt Başarılı !');
                        }
                      },
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Zaten hesabın var mı?',
                        style: TextStyle(color: isDark ? Colors.grey : Colors.grey[800]),
                      ),
                      CustomTextButton(
                        onPressed: () => Navigator.pop(context),
                        text: " Giriş Yap",
                        textStyle: AppFonts.Firstfont(
                            color: isDark ? AppColors.mor2:AppColors.darkyellow,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              ),
            ),
          ),
        ),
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
