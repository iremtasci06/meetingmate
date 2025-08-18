import 'package:flutter/material.dart';
import 'package:meetingmate/View/TodayNotes/NotePage.dart';
import 'package:meetingmate/utils/appBar.dart';
import 'package:meetingmate/utils/color.dart';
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
    final noteVM = context.watch<TodayNoteViewModel>();
    final notes = noteVM.todayNotes;

    return Scaffold(
      backgroundColor: settings.theme == 'light' ? Colors.white : Colors.black,
      appBar: CustomAppBar(title: 'Today Notes'),
      body: notes.isEmpty
          ? Center(
        child: Text(
          "Bugün not yok",
          style: TextStyle(color: AppColors.secondwhite),
        ),
      )
          : ListView.builder(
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
              setState(() {
                notes.removeAt(index);
              });

              await context
                  .read<DeleteNoteViewModel>()
                  .deleteNoteById(note.id);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Not silindi")),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
              child: Card(
                color: AppColors.grey0,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Icon(Icons.note_alt_outlined, color: Colors.white),
                  title: Text(
                    formattedDate,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  subtitle: Text(
                    note.note ?? '',
                    style: TextStyle(color: AppColors.darkpink),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios, color: Colors.white),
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
    );
  }
}

