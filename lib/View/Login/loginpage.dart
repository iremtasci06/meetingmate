import 'package:firebase_auth/firebase_auth.dart';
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
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:meetingmate/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    double widthscreen = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar(title: 'Welcome to MeetingMate'),
      body: Padding(
        padding: const EdgeInsets.only(top: 56.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Hoşgeldiniz',style: TextStyle(color: AppColors.darkyellow,fontSize: 20,fontWeight: FontWeight.w600),),
                    SizedBox(height: 5,),
                    CircleAvatar(
                      radius: 72,
                      backgroundColor: AppColors.darkyellow,
                      child: CircleAvatar(
                        backgroundImage: const AssetImage('assets/images/meeting.JPG'),
                        radius: 70,
                      ),
                    ),
                    SizedBox(height: widthscreen / 11),
                    txtfieldOlustur(
                        'Kullanıcı Adı giriniz',
                        Icons.person, _kullaniciAdiController,
                    ),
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
                            rememberme: context.read<RememberMe>().rememberMe,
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
                    CheckboxListTile(
                      title: const Text("Beni Hatırla"),
                      value: context.watch<RememberMe>().rememberMe,
                      onChanged: (value) {
                        context.read<RememberMe>().toggleRememberMe(value!);
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                    CustomTextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                      },
                      text: "Hesabın yok mu? Kayıt Ol",
                      textStyle: AppFonts.Firstfont(
                        color: AppColors.orange,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                        onPressed: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                              builder: (context) => const ForgotPasswordPage(),
                          ),
                          );
                        },
                        child: Text('Şifremi Unuttum',
                          style: TextStyle(
                            color: Color(0xff3338A0),
                            decoration: TextDecoration.underline, // ✨ Alt çizgi
                            decorationColor: Color(0xff3338A0),          // Çizgi rengi (opsiyonel)
                            decorationThickness: 2,    ),)
                    ),
                  ],


            ),
          ),
        ),
      ),
    );
  }
  Widget txtfieldOlustur(String hint, IconData icon, TextEditingController controller, {bool obscureText = false}) {
    return TextField(
      cursorColor: Colors.black,
      controller: controller,
      obscureText: obscureText,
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
