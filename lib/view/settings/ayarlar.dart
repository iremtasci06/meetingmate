import 'dart:io';

import 'package:Notlarim/View/Settings/hesapsil.dart';
import 'package:Notlarim/View/Settings/yeni_sifre.dart';
import 'package:Notlarim/services/note_service.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/past_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/today_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // Tekrar kullanılabilir AlertDialog fonksiyonu
  Future<void> showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String content,
    required VoidCallback onConfirm,
    IconData? icon,
    Color iconColor = Colors.redAccent,
  }) async {
    return showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            backgroundColor: Colors.grey.shade800,
            elevation: 24,
            title: Row(
              children: [
                if (icon != null) Icon(icon, color: iconColor),
                if (icon != null) const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: Text(
              content,
              style: const TextStyle(color: Colors.white70),
            ),
            actions: [
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.grey.shade700,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                ),
                onPressed: () => Navigator.pop(ctx),
                child: const Text('İptal'),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.mor2,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  onConfirm();
                },
                child: const Text('Evet'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    NoteServicee noteServicee = NoteServicee();

    return Scaffold(
      appBar: CustomAppBar(title: '⚙️ Ayarlar'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
        child: Column(
          children: [
            const SizedBox(height: 15),
            // Tema Kartı
            Card(
              elevation: 4,
              shadowColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  color: isDark ? Colors.amber : Colors.deepPurple,
                  size: 28,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 4,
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
            // Şifre Kartı
            Card(
              elevation: 4,
              shadowColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Icon(Icons.lock_reset, color: AppColors.orange),
                title: const Text("Şifremi Yenile"),
                subtitle: Text(
                  "Şifrenizi güncelleyin",
                  style: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    Platform.isIOS
                        ? CupertinoPageRoute(
                          builder: (_) => ChangePasswordPage(),
                        )
                        : MaterialPageRoute(
                          builder: (_) => const ChangePasswordPage(),
                        ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Oturumu Kapat Butonu
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.grey.shade600,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () async {
                      await showConfirmationDialog(
                        context: context,
                        title: 'Oturumu Kapat',
                        content: 'Çıkış yapmak istediğinize emin misiniz?',
                        icon: Icons.logout,
                        iconColor: AppColors.mor1,
                        onConfirm: () async {
                          noteServicee.todayNotes.clear();
                          noteServicee.chooiseNotes.clear();
                          noteServicee.pastNotes.clear();
                          context.read<NoteViewModel>().clearNotes();
                          context.read<TodayNoteViewModel>().clearNotes();
                          context.read<PastNoteViewModel>().clearNotes();
                          await FirebaseAuth.instance.signOut();
                          Phoenix.rebirth(context);
                        },
                      );
                    },
                    child: const Text(
                      "Oturumu Kapat",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Hesabı Sil Butonu
                  TextButton(
                    onPressed: () {
                      showConfirmationDialog(
                        context: context,
                        title: 'Hesabı Sil',
                        content: 'Bu işlemi geri alamazsınız. Emin misiniz?',
                        icon: Icons.warning,
                        iconColor:
                            isDark ? AppColors.mor1 : AppColors.darkyellow,
                        onConfirm: () {
                          Platform.isIOS
                              ? CupertinoPageRoute(
                                builder: (context) => Hesapsil(),
                              )
                              : Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Hesapsil(),
                                ),
                              );
                        },
                      );
                    },
                    child: const Text(
                      'Hesabımı Sil',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
