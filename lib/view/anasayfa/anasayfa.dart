import 'dart:io';

import 'package:Notlarim/View/gecmisnotlar/gecmisnotlar.dart';
import 'package:Notlarim/View/Settings/ayarlar.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/utils/infocard.dart';
import 'package:Notlarim/view/bugunnotlar/bugun_not.dart';
import 'package:Notlarim/view/gorevler_notlar/takvim.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AnasayfaPage extends StatelessWidget {
  const AnasayfaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    double widthscreen = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Anasayfa',
        automaticallyImplyLeading: false,
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: 600,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildInfoMessage("Buradaki butonlardan istediğin özelliğe hızlıca ulaşabilirsin.", isDark,AppColors.darkyellow,Colors.white),
                  SizedBox(height: widthscreen / 11),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildHomeButton(
                        settings: settings,
                        icon: Icons.note_add,
                        label: "Yeni Not Oluştur",
                        onTap: () {
                          Navigator.push(
                              context,
                              Platform.isIOS ? CupertinoPageRoute(builder: (_) => const CalendarPage())
                              :MaterialPageRoute(builder: (_) => const CalendarPage()));
                        },
                      ),
                      _buildHomeButton(
                        settings: settings,
                        icon: Icons.task,
                        label: "Günün Notları",
                        onTap: () {
                          Navigator.push(
                              context,
                              Platform.isIOS ? CupertinoPageRoute(builder: (_) => const TodaymeetingsPage())
                              :MaterialPageRoute(builder: (_) => const TodaymeetingsPage()));
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildHomeButton(
                        settings: settings,
                        icon: Icons.history,
                        label: "Geçmiş Notlarım",
                        onTap: () {
                          Navigator.push(
                              context,
                              Platform.isIOS ? CupertinoPageRoute(builder: (_) => const HistoryPage())
                                  : MaterialPageRoute(builder: (_) => const HistoryPage()));
                        },
                      ),
                      _buildHomeButton(
                        settings: settings,
                        icon: Icons.settings,
                        label: "Ayarlar",
                        onTap: () {
                          Navigator.push(
                              context, Platform.isIOS ? CupertinoPageRoute(builder: (_) => const SettingsPage())
                              :MaterialPageRoute(builder: (_) => const SettingsPage()));
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}

Widget _buildHomeButton({
  required SettingsManager settings,
  required IconData icon,
  required String label,
  required VoidCallback onTap,
}) {
  final isDark = settings.themeMode == ThemeMode.dark;
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 140,
      height: 180,
      decoration: BoxDecoration(
        gradient: isDark
            ? LinearGradient(
          colors: [Colors.black, Colors.grey.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        )
            : LinearGradient(
          colors: [Colors.white, Colors.white], // tek renk görünmesi için
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isDark ? Colors.grey.shade800: AppColors.darkyellow,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.mor1 : Colors.grey,
            blurRadius: 10,
            offset: isDark ? const Offset(2, 2) : const Offset(0, 0),
          )
        ],
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isDark?  AppColors.secondwhite : AppColors.darkyellow , size: 40),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(color: isDark ?  AppColors.secondwhite : AppColors.black, fontSize: 14),
          ),
        ],
      ),
    ),
  );
}
