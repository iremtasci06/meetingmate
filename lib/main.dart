import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:meetingmate/View/Login/loginpage.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_media.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/addviewmodel.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/delete_imageviewmodel.dart';
import 'package:meetingmate/viewmodels/audioviewmodel/speechviewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/past_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/today_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:meetingmate/viewmodels/userviewmodel/login_viewmodel.dart';
import 'package:meetingmate/viewmodels/userviewmodel/register_viewmodel.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
     MultiProvider(providers: [
       ChangeNotifierProvider(create: (_) =>RegisterViewModel()),//kayıt için
       ChangeNotifierProvider(create: (_) =>LoginViewModel()), //giriş için//silinecek
       ChangeNotifierProvider(create: (_)=>NoteViewModel()), //not ekler ve seçilen güne ait notları getirir.
       ChangeNotifierProvider(create: (_)=>PastNoteViewModel()), //geçmiş notları getirir
       ChangeNotifierProvider(create: (_)=>TodayNoteViewModel()), //bugünki notları getirir
       ChangeNotifierProvider(create: (_)=> DeleteNoteViewModel()), // notu siler
       ChangeNotifierProvider(create: (_) => PasswordVisibilityProvider()), //küçük provider
       ChangeNotifierProvider(create: (_)=> CalendarViewModel()),           //takvim provider
       ChangeNotifierProvider(create: (_) => BottomBarProvider()),
       ChangeNotifierProvider(create: (_) => MediaService()),
       ChangeNotifierProvider(create: (_) => AudioViewModel()),
       ChangeNotifierProvider(create: (_) => SpeechViewModel()),
       ChangeNotifierProvider(create: (_) => DeleteImageViewModel()),
       ChangeNotifierProvider<SettingsManager>(create: (_) => SettingsManager(),), // factory constructor hep aynı instance'ı döndürüyor),
     ],

       child: const MyApp(),)
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final theme = context.watch<SettingsManager>().theme;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: theme == "dark" ? Brightness.dark : Brightness.light,
      ),
      home: LoginScreen(),
    );
  }
}