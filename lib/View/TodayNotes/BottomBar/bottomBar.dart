import 'package:Notlarim/View/TodayNotes/BottomBar/bottombar_fontdialog.dart';
import 'package:Notlarim/View/TodayNotes/BottomBar/bottombar_image/bottombar_imagedialog.dart';
import 'package:Notlarim/View/TodayNotes/BottomBar/bottombar_pickerdialog.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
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

        if (index == 0) {
          FontAc(context);
        } else if (index == 1) {
          PaletteAc(context);
        } else if (index == 2) {
          if (sayac < 4) {
            FotoorGaleri(context, id);
          } else {
            EasyLoading.showToast('Sadece 4 resim ekleyebilirsiniz !');
          }
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.create_outlined), label: 'Yazı Stili'),
        BottomNavigationBarItem(icon: Icon(Icons.palette_outlined), label: 'Renk'),
        BottomNavigationBarItem(icon: Icon(Icons.image), label: 'Resim'),
      ],
    );
  }
}


