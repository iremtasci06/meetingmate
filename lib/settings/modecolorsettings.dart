import 'package:flutter/material.dart';
import 'package:meetingmate/utils/color.dart';

final ThemeData customLightTheme = ThemeData(
  brightness: Brightness.light,
    scaffoldBackgroundColor:Color(0xFFFCF9FF),
  inputDecorationTheme: const InputDecorationTheme(
    hintStyle: TextStyle(color: Colors.blueGrey), // light için
  ),
  listTileTheme: const ListTileThemeData(
    textColor: Colors.black, // ListTile yazı rengi
    iconColor: Colors.orange, // ikon rengi
  ),
  cardTheme: CardTheme(
    color: Colors.white, // Kart rengi (light)
    shadowColor: Colors.grey.withOpacity(0.3), // gölge
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16), // köşe yumuşatma
    ),
  ),
);

final ThemeData customDarkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor:Colors.black,
  inputDecorationTheme: InputDecorationTheme(
    hintStyle: TextStyle(color:Colors.grey[600]), // dark için
  ),
);

//#BFB888 ismini koyamadığım bir renk,
//#70718F gri olan renk