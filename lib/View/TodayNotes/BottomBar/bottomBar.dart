import 'package:flutter/material.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_fontdialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_image/bottombar_imagedialog.dart';
import 'package:meetingmate/View/TodayNotes/BottomBar/bottombar_pickerdialog.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:provider/provider.dart';

/// 2️⃣ CustomBottomBar widget
class CustomBottomBar extends StatelessWidget {
  final String id;
  final int sayac;


  const CustomBottomBar(this.id,this.sayac, {super.key});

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
        if(index == 2 && sayac<4) {FotoorGaleri(context,id);}
        else{
          ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
          content: Text("Sadece 4 resim ekleyebilirsiniz"),
          duration: const Duration(seconds: 2),
          ),
        );
      };
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.create_outlined), label: 'Yazı Stili'),
        BottomNavigationBarItem(icon: Icon(Icons.palette_outlined), label: 'Renk'),
        BottomNavigationBarItem(icon: Icon(Icons.image), label: 'Resim'),
      ],
    );
  }
}


