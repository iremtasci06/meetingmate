import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:meetingmate/settings/settings.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:provider/provider.dart';

class ExtendPage extends StatelessWidget {
  const ExtendPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    return Scaffold(
      appBar: AppBar(title: const Text('Singleton + Provider'),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Tema: ${settings.theme}",style: TextStyle(
              color: settings.theme == "light" ? Colors.black : Colors.white,
            ),),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                settings.changeTheme(
                  settings.theme == "light" ? "dark" : "light",
                );
              },
              child: const Text("Temayı Değiştir"),
            ),
          ],
        ),
      ),
    );
  }
}
