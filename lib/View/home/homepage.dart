import 'package:flutter/material.dart';
import 'package:meetingmate/View/Settings/Settings.dart';
import 'package:meetingmate/View/TodayNotes/Todaymeetings.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/View/Notes/Calendar.dart';
import 'package:meetingmate/View/History/History.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/infocard.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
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
                  buildInfoMessage("Buradaki butonlardan istediğin özelliğe hızlıca ulaşabilirsin.", isDark),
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
                              MaterialPageRoute(
                                  builder: (_) => const CalendarPage()));
                        },
                      ),
                      _buildHomeButton(
                        settings: settings,
                        icon: Icons.task,
                        label: "Günün Notları",
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const TodaymeetingsPage()));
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
                              MaterialPageRoute(
                                  builder: (_) => const HistoryPage()));
                        },
                      ),
                      _buildHomeButton(
                        settings: settings,
                        icon: Icons.settings,
                        label: "Ayarlar",
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SettingsPage()));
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
          borderRadius: BorderRadius.circular(16),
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
