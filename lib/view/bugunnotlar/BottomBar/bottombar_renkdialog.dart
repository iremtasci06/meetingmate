import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:provider/provider.dart';

void palettedialog(BuildContext context,String id) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Renk Seç'),
        content: SingleChildScrollView(
          child: BlockPicker(
            pickerColor: Colors.orange,
            onColorChanged: (color) {
              context.read<BottomBarProvider>().setTextColor(id,color);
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
void paletteactitle(BuildContext context,id) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Başlık Rengi Seç'),
        content: SingleChildScrollView(
          child: BlockPicker(
            pickerColor: Colors.orange,
            onColorChanged: (color) {
              context.read<BottomBarProvider>().setTitleColor(id,color);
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
