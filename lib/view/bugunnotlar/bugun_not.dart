import 'dart:io';

import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/utils/infocard.dart';
import 'package:Notlarim/view/bugunnotlar/NotePage.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/today_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class TodaymeetingsPage extends StatefulWidget {
  const TodaymeetingsPage({super.key});

  @override
  State<TodaymeetingsPage> createState() => _TodaymeetingsPageState();
}

class _TodaymeetingsPageState extends State<TodaymeetingsPage> {
  @override
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TodayNoteViewModel>(
        context,
        listen: false,
      ).fetchTodayNotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;
    final noteVM = context.watch<TodayNoteViewModel>();
    final cvm = context.watch<CalendarViewModel>();
    final nvm = context.watch<NoteViewModel>();
    final notes = noteVM.todayNotes;

    return Scaffold(
      appBar: CustomAppBar(title: 'Günün Notları'),
      body:
          notes.isEmpty
              ? Padding(
                padding: const EdgeInsets.all(16.0),
                child: buildInfoMessage(
                  'Bugüne ait not yok',
                  isDark,
                  AppColors.darkyellow,
                  Colors.white,
                ),
              )
              : Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: ListView.builder(
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final note = notes[index];
                    final id = note.id;
                    final date = note.createdAt;
                    final formattedDate =
                        "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";

                    return Dismissible(
                      key: Key(note.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) async {
                        notes.remove(note);

                        await context
                            .read<DeleteNoteViewModel>()
                            .deleteNoteById(note.id);

                        EasyLoading.showToast('Not Silindi');
                        nvm.chooiseNotes.remove(note);
                        noteVM.todayNotes.remove(note);
                        cvm.loadNotes();
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 4.0,
                        ),
                        child: Card(
                          elevation: 10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.note_alt_outlined,
                              color: AppColors.mor2,
                            ),
                            title: Text(
                              formattedDate,
                              style: TextStyle(fontSize: 18),
                            ),
                            subtitle: Text(
                              note.note,
                              style: TextStyle(color: AppColors.neongreen),
                            ),
                            trailing: Icon(Icons.arrow_forward_ios),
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
                ),
              ),
    );
  }
}
