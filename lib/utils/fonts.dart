import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppFonts {
  static final color = Colors.black;

  //NOTOSANSWANCHO
  static TextStyle Firstfont({
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black,
  }) {
    return GoogleFonts.notoSansWancho(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }
}