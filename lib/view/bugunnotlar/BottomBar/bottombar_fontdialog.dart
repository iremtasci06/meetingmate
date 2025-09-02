import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/audioviewmodel/addviewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void FontAc(BuildContext context,String id) {
  final fonts = [
    'Roboto',
    'Open Sans',
    'Oswald',
    'Montserrat',
    'Merriweather',
  ];

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ), // Dark mode uyumlu
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Font Seç",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              itemCount: fonts.length,
              separatorBuilder: (_, __) => Divider(color: Colors.grey[700]),
              itemBuilder: (context, index) {
                String fontName = fonts[index];
                return ListTile(
                  leading: const Icon(Icons.font_download),
                  title: Text(
                    fontName,
                    style: GoogleFonts.getFont(fontName, fontSize: 18,),
                  ),
                  onTap: () {
                    context.read<BottomBarProvider>().setFont(fontName,id);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ],
        ),
      );
    },
  );
}

