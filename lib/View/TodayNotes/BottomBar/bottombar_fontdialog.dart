import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:provider/provider.dart';

void FontAc(BuildContext context){
  final fonts = [
    'Roboto',
    'Open Sans',
    'Oswald',
    'Montserrat',
    'Merriweather',
  ];

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Font Seç'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: fonts.length,
            itemBuilder: (context, index) {
              String fontName = fonts[index];
              return ListTile(
                title: Text(
                  fontName,
                  style: GoogleFonts.getFont(fontName, fontSize: 18),
                ),
                onTap: () {
                  context.read<BottomBarProvider>().changeFont(fontName);
                  Navigator.pop(context);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            child: const Text('Kapat'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      );
    },
  );
}