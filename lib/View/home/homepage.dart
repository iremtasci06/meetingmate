import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/View/Notes/Calendar.dart';
import 'package:meetingmate/View/Extend/ExtendPage.dart';
import 'package:meetingmate/View/History/History.dart';
import 'package:meetingmate/View/SesKayit/Todaymeetings.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

class AnasayfaPage extends StatelessWidget {
  const AnasayfaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    double widthscreen = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: settings.theme == "dark" ? Colors.black : Colors.white,
      appBar: CustomAppBar(
        title: 'MeetingMate Home',
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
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
                        icon: Icons.mic,
                        label: "Ses Kaydı Başlat",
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
                                  builder: (_) => const ExtendPage()));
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
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 140,
      height: 200,
      decoration: BoxDecoration(
        color: settings.theme == "dark" ? Colors.grey[900] : AppColors.darkyellow,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkyellow,
            blurRadius: 8,
            offset: Offset(2, 2),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.secondwhite, size: 40),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ],
      ),
    ),
  );
}

