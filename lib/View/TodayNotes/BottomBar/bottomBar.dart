import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_fontdialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_imagedialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_pickerdialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_save.dart';
import 'package:meetingmate/models/audio_model.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:provider/provider.dart';

/// 2️⃣ CustomBottomBar widget
class CustomBottomBar extends StatelessWidget {
  final String id;
  final TextEditingController titleController;
  final TextEditingController notesController;
  final List<XFile> images;


  const CustomBottomBar(this.id,this.titleController, this.notesController, this.images, {super.key});

  @override
  Widget build(BuildContext context) {
    int selectedIndex = context.watch<BottomBarProvider>().selectedIndex;
    Color select = context.watch<BottomBarProvider>().selectedtextColor;

    return BottomNavigationBar(
      currentIndex: selectedIndex,
      selectedItemColor: select,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        context.read<BottomBarProvider>().changeIndex(index);

        if(index == 0) FontAc(context);
        if(index == 1) PaletteAc(context);
        if(index == 2) FotoorGaleri(context,id);
        if(index == 3){
          final note = AudioNote(
            id: '',
            title: titleController.text,
            notes: notesController.text,
            imageUrls: [], // Boş bırakıyoruz, Storage URL'leri Kaydet fonksiyonunda alınacak
          );
          Kaydet(context,id, note, images);
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.create_outlined), label: 'Font'),
        BottomNavigationBarItem(icon: Icon(Icons.palette_outlined), label: 'Palette'),
        BottomNavigationBarItem(icon: Icon(Icons.image), label: 'Image'),
        BottomNavigationBarItem(icon: Icon(Icons.save), label: 'Save'),
        BottomNavigationBarItem(icon: Icon(Icons.picture_as_pdf), label: 'PDF'),
      ],
    );
  }
}



