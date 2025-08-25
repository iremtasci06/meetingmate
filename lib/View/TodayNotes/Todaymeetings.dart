import 'package:flutter/material.dart';
import 'package:meetingmate/View/TodayNotes/NotePage.dart';
import 'package:meetingmate/models/notes_model.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
import 'package:meetingmate/utils/infocard.dart';
import 'package:meetingmate/viewmodels/all.providers.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/add_chooise_note_viewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/delete_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/noteviewmodel/today_noteviewmodel.dart';
import 'package:meetingmate/viewmodels/settingsviewmodel.dart';
import 'package:provider/provider.dart';

class TodaymeetingsPage extends StatefulWidget {
  const TodaymeetingsPage({super.key});

  @override
  State<TodaymeetingsPage> createState() => _TodaymeetingsPageState();
}

class _TodaymeetingsPageState extends State<TodaymeetingsPage> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<TodayNoteViewModel>(context, listen: false).fetchTodayNotes()
    );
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
      body: notes.isEmpty
          ? Padding(
            padding: const EdgeInsets.all(16.0),
            child:buildInfoMessage('Bugüne ait not yok', isDark),
          )
          : Padding(
            padding: const EdgeInsets.only(top:16.0),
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

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Not silindi")),
                );
                nvm.chooiseNotes.removeAt(index);
                noteVM.todayNotes.removeAt(index);
                cvm.loadNotes();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.note_alt_outlined,color: AppColors.mor2,),
                    title: Text(
                      formattedDate,
                      style: TextStyle( fontSize: 18),
                    ),
                    subtitle: Text(
                      note.note ?? '',
                      style: TextStyle(color: AppColors.neongreen),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) =>  RegaudioPage(id)),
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

