import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:meetingmate/Pages/History/NotePage.dart';
import 'package:meetingmate/Pages/Login/loginpage.dart';
import 'package:meetingmate/all.providers.dart';
import 'package:meetingmate/services/notes_services.dart';
import 'package:meetingmate/settings/settings.dart';
import 'package:meetingmate/viewmodels/note_viewmodel.dart';
import 'package:meetingmate/viewmodels/user_viewmodel.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
     MultiProvider(providers: [
       ChangeNotifierProvider(create: (_)=>NoteService()),
       ChangeNotifierProvider(create: (_)=>NoteViewModel()),
       ChangeNotifierProvider(create: (_) => UserViewModel()),
       ChangeNotifierProvider(create: (_) => PasswordVisibilityProvider()),
       ChangeNotifierProvider(create: (_)=> CalendarViewModel()),
       ChangeNotifierProvider<SettingsManager>(
         create: (_) => SettingsManager(), // factory constructor hep aynı instance'ı döndürüyor
       ),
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