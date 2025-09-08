import 'dart:io';

import 'package:Notlarim/models/notes_model.dart';
import 'package:Notlarim/utils/appBar.dart';
import 'package:Notlarim/utils/color.dart';
import 'package:Notlarim/utils/infocard.dart';
import 'package:Notlarim/view/bugunnotlar/NotePage.dart';
import 'package:Notlarim/viewmodels/all.providers.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/noteviewmodel/past_noteviewmodel.dart';
import 'package:Notlarim/viewmodels/settingsviewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    super.initState();
    // Geçmiş notları yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
          Provider.of<PastNoteViewModel>(
            context,
            listen: false,
          ).fetchPastNotes();
    });
  }

  // Filtreleme fonksiyonu
  List<Note> filterNotes(List<Note> notes, String selectedFilter) {
    final now = DateTime.now();
    DateTime threshold;

    switch (selectedFilter) {
      case 'Son 1 Hafta':
        threshold = now.subtract(Duration(days: 7));
        break;
      case 'Son 1 Ay':
        threshold = DateTime(now.year, now.month - 1, now.day);
        break;
      case 'Son 3 Ay':
        threshold = DateTime(now.year, now.month - 3, now.day);
        break;
      default:
        threshold = DateTime(2000); // tüm notlar
    }

    return notes.where((note) => note.createdAt.isAfter(threshold)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsManager>();
    final isDark = settings.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Geçmiş Notlar',
        actions: [
          Consumer<BottomBarProvider>(
            builder: (context, fvm, child) {
              return DropdownButton<String>(
                iconSize: 30,
                value: fvm.selectedFilter,
                underline: SizedBox(),
                dropdownColor: Colors.grey[800],
                style: TextStyle(color: Colors.white),
                items:
                    ['Son 1 Hafta', 'Son 1 Ay', 'Son 3 Ay']
                        .map(
                          (filter) => DropdownMenuItem(
                            value: filter,
                            child: Text(
                              filter,
                              style: TextStyle(color: AppColors.mor1),
                            ),
                          ),
                        )
                        .toList(),
                onChanged: (value) {
                  if (value != null) {
                    fvm.selectedFilter = value; // notifyListeners tetiklenir
                  }
                },
              );
            },
          ),
        ],
      ),
      body: Consumer3<PastNoteViewModel, BottomBarProvider, CalendarViewModel>(
        builder: (context, pastModel, fvm, cvm, child) {
          final filteredNotes = filterNotes(
            pastModel.pastNotes,
            fvm.selectedFilter,
          );
          if (filteredNotes.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: buildInfoMessage(
                'Geçmişe ait not yok',
                isDark,
                AppColors.darkyellow,
                Colors.white,
              ),
            );
          }

          return ListView.builder(
            itemCount: filteredNotes.length,
            itemBuilder: (context, index) {
              final note = filteredNotes[index];
              final formattedDate =
                  "${note.createdAt.year}-${note.createdAt.month.toString().padLeft(2, '0')}-${note.createdAt.day.toString().padLeft(2, '0')}";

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
                  // Servisten sil
                  await context.read<DeleteNoteViewModel>().deleteNoteById(
                    note.id,
                  );

                  EasyLoading.showToast('Not Silindi');
                  pastModel.pastNotes.remove(note);
                  filteredNotes.remove(note);
                  cvm.loadNotes();
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    shadowColor: Colors.black,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Icon(
                        Icons.note_alt_outlined,
                        color: AppColors.mor1,
                      ),
                      title: Text(
                        formattedDate,
                        style: TextStyle(fontSize: 18),
                      ),
                      subtitle: Text(
                        note.note,
                        style: TextStyle(
                          color: AppColors.neongreen,
                          fontSize: 15,
                        ),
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
                                builder: (_) => RegaudioPage(note.id),
                              )
                              : MaterialPageRoute(
                                builder: (_) => RegaudioPage(note.id),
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
      ),
    );
  }
}
