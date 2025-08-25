import 'package:flutter/material.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_fontdialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_imagedialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_pickerdialog.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:provider/provider.dart';

/// 2️⃣ CustomBottomBar widget
class CustomBottomBar extends StatelessWidget {
  final String id;


  const CustomBottomBar(this.id, {super.key});

  @override
  Widget build(BuildContext context) {
    int selectedIndex = context.watch<BottomBarProvider>().selectedIndex;
    Color select = context.watch<BottomBarProvider>().selectedtextColor ?? Colors.yellow;

    return BottomNavigationBar(
      currentIndex: selectedIndex,
      selectedItemColor: select,
      unselectedItemColor: Colors.grey,
      onTap: (index) {
        context.read<BottomBarProvider>().changeIndex(index);

        if(index == 0) FontAc(context);
        if(index == 1) PaletteAc(context);
        if(index == 2) FotoorGaleri(context,id);
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.create_outlined), label: 'Font'),
        BottomNavigationBarItem(icon: Icon(Icons.palette_outlined), label: 'Palette'),
        BottomNavigationBarItem(icon: Icon(Icons.image), label: 'Image'),
      ],
    );
  }
}



