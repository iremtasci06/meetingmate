import 'package:flutter/material.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';
import 'dart:io' show Platform;

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: CustomAppBar(title: '⚙️ Ayarlar'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 8.0),
        child: Column(
          children: [
            // Tema Seçeneği için Kart
            Card(
              elevation: 6,
              shadowColor: isDark ? Colors.tealAccent.withOpacity(0.3) : Colors.grey.withOpacity(0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  color: isDark ? Colors.amber : Colors.deepPurple,
                  size: 28,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                title: const Text(
                  "Tema",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text(
                  isDark ? "Koyu Mod" : "Açık Mod",
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                trailing: Switch(
                  activeColor: AppColors.darkyellow,
                  value: isDark,
                  onChanged: (value) {
                    settings.changeTheme(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
