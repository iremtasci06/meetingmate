import 'dart:io';

import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/utils/infocard.dart';
import 'package:Notlarim/view/bugunnotlar/NotePage.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class TodolistItemWidget extends StatelessWidget {
  const TodolistItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CalendarViewModel>();
    final nvm = context.watch<NoteViewModel>();
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    return Consumer<NoteViewModel>(
      builder: (context, noteservice, child) {
        final noteList = noteservice.chooiseNotes;
        print("notlar : $noteList");
        if (noteList.isEmpty) {
          return Column(
            children: [
              SizedBox(height: 40),
              buildInfoMessage(
                'Bu tarihe ait not yok',
                isDark,
                Color(0xffe6ffe6),
                Color(0xffffe6ff),
              ),
            ],
          );
        }
        return ListView.builder(
          padding: EdgeInsets.only(top: 40),
          physics: AlwaysScrollableScrollPhysics(),
          itemCount: noteList.length,
          itemBuilder: (context, index) {
            final date = noteList[index].createdAt;
            final note = noteList[index].note;
            final id = noteList[index].id;
            final formattedDate =
                "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
            //toIso8601String
            return Dismissible(
              key: Key(noteList[index].id),
              direction: DismissDirection.endToStart, // Sağdan sola kaydırma

              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Icon(Icons.delete, color: Colors.white),
              ),

              onDismissed: (direction) async {
                await context.read<DeleteNoteViewModel>().deleteNoteById(
                  noteList[index].id,
                );
                await nvm.fetchNotes(noteList[index].createdAt);
                nvm.chooiseNotes.remove(noteList[index]);
                EasyLoading.showToast(
                  'Not silindi',
                  toastPosition: EasyLoadingToastPosition.bottom,
                );
                vm.loadNotes();
              },

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 5),
                child: Card(
                  color: isDark ? Colors.grey.shade800 : Colors.white,
                  shadowColor: Colors.black,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.note_alt_outlined,
                      color: AppColors.mor1,
                    ),
                    title: Text(formattedDate, style: TextStyle(fontSize: 18)),
                    subtitle: Text(
                      note,
                      style: TextStyle(color: AppColors.neongreen),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.darkyellow,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        Platform.isIOS
                            ? CupertinoPageRoute(
                              builder: (_) => RegaudioPage(id),
                            )
                            : MaterialPageRoute(
                              builder: (_) => RegaudioPage(id),
                            ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
