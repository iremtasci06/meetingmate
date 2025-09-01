import 'package:Notlarim/View/Login/loginpage.dart';
import 'package:Notlarim/View/Login/rememberme.dart';
import 'package:Notlarim/View/SplashScreen.dart';
import 'package:Notlarim/settings/modecolorsettings.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/audioviewmodel/addviewmodel.dart';
import 'package:Notlarim/viewmodels/audioviewmodel/delete_imageviewmodel.dart';
import 'package:Notlarim/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:Notlarim/viewmodels/mediaviewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/past_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/today_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:Notlarim/viewmodels/userviewmodel/delete_user_viewmodel.dart';
import 'package:Notlarim/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:Notlarim/viewmodels/userviewmodel/register_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:intl/date_symbol_data_local.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // ters çevrilmiş dikey de izin verir
  ]);
  final settings = SettingsManager();
  await settings.loadTheme();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await initializeDateFormatting('tr_TR', null);
  //final rememberMe = RememberMe();
  //await rememberMe.loadRememberMe();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
     Phoenix(
       child: MultiProvider(providers: [
         ChangeNotifierProvider(create: (_) =>RegisterViewModel()),//kayıt için
         ChangeNotifierProvider(create: (_) =>LoginViewModel()), //giriş için//silinecek
         ChangeNotifierProvider(create: (_)=>NoteViewModel()), //not ekler ve seçilen güne ait notları getirir.
         ChangeNotifierProvider(create: (_)=>PastNoteViewModel()), //geçmiş notları getirir
         ChangeNotifierProvider(create: (_)=>TodayNoteViewModel()), //bugünki notları getirir
         ChangeNotifierProvider(create: (_)=> DeleteNoteViewModel()), // notu siler
         ChangeNotifierProvider(create: (_) => PasswordVisibilityProvider()), //küçük provider
         ChangeNotifierProvider(create: (_)=> CalendarViewModel()),           //takvim provider
         ChangeNotifierProvider(create: (_) => BottomBarProvider()),
         ChangeNotifierProvider(create: (_) => MediaViewModel()),
         ChangeNotifierProvider(create: (_) => AudioViewModel()),
         ChangeNotifierProvider(create: (_) => SpeechViewModel()),
         ChangeNotifierProvider(create: (_) => DeleteImageViewModel()),
         ChangeNotifierProvider(create: (_) => DeleteViewModel()), //user siler
         //ChangeNotifierProvider(create: (_) => rememberMe),
         ChangeNotifierProvider(
           create: (_) {
             final rm = RememberMe();
             return rm;
           },
         ),
         ChangeNotifierProvider(create: (_) => SifreYenile()),
         ChangeNotifierProvider<SettingsManager>(create: (_) => SettingsManager(),), // factory constructor hep aynı instance'ı döndürüyor),
       ],
           child: const MyApp(),
       ),
     ),
      );
  configLoading();
}
void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.yellow
    ..backgroundColor = Colors.green
    ..indicatorColor = Colors.yellow
    ..textColor = Colors.yellow
    ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = true
    ..dismissOnTap = false;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsManager>(
      builder: (context, settings, child) {
        return MaterialApp(
          locale: const Locale('tr', 'TR'),
          debugShowCheckedModeBanner: false,
          theme: customLightTheme,
          darkTheme: customDarkTheme,
          themeMode: settings.themeMode,
          home: SplashScreen(),
          builder: EasyLoading.init(),
        );
      },
    );
  }
}