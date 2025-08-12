import 'package:flutter/material.dart';
import 'package:meetingmate/settings/settings.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/Pages/Notes/Calendar.dart';
import 'package:meetingmate/Pages/Extend/ExtendPage.dart';
import 'package:meetingmate/Pages/History/History.dart';
import 'package:meetingmate/Pages/SesKayit/Todaymeetings.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:provider/provider.dart';

class AnasayfaPage extends StatelessWidget {
  const AnasayfaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    double widthscreen = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor:Colors.black,
      appBar: CustomAppBar(
        title: 'MeetingMate Home',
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
                  Text(
                    'Aşağıdaki işlemlerden birini seçiniz',
                    style: TextStyle(
                      color: AppColors.secondwhite,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: widthscreen / 11),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildHomeButton(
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
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.closepurple,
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

